# Brev Launchable for intro-to-python

One Launchable for the whole course, backed by one prebuilt Docker image.
Students create a single instance at the start of the course and keep it for
all five weeks — stopping (not deleting) between sessions preserves their work
on the instance's volume.

Modeled on NVIDIA's [accelerated-computing-hub](https://github.com/NVIDIA/accelerated-computing-hub)
Brev architecture as adapted by
[intro-ml-programming](https://github.com/lwgray/intro-ml-programming): Brev
consumes [`brev/launchables/docker-compose.yml`](../brev/launchables/docker-compose.yml)
by URL, shared entrypoint scripts live in [`brev/`](../brev/), and the image is
defined by [`brev/images/dockerfile`](../brev/images/dockerfile).

## The image

| Image | Weeks | Base | Contents |
|---|---|---|---|
| `ghcr.io/lawrencegray-brt/intro-python-base` | 1–5 | CPU, python 3.12-slim | JupyterLab + `requests` + the repo checkout |

This course is pure Python — there are no datasets or model weights to
prefetch, so there are no prefetch scripts and the image is small (~1 GB).
The only runtime network use is Week 5's [Deck of Cards API](https://deckofcardsapi.com),
a live REST API the notebooks call by design.

JupyterLab opens on `Start_Here.ipynb` at the repo root, which links to every
week's notebooks (the week folders contain spaces, so links are URL-encoded).

## One-time setup

1. **Push to GitHub.** The repo must be **public** — Brev fetches the compose
   file by URL anonymously, and the boot-time `git pull` is anonymous too.
2. **Publish the image.** Push to `main` (or run the *Build Brev images*
   workflow from the Actions tab). The workflow builds the `base` target and
   pushes to ghcr.io.
3. **Make the package public.** ghcr packages are private by default and Brev
   pulls anonymously — this is the most common silent failure (instance boot
   fails on the image pull). GitHub → Profile → Packages →
   `intro-python-base` → Package settings → Change visibility → Public.
4. Log in at [brev.nvidia.com](https://brev.nvidia.com) and select the course
   organization.

## Creating the Launchable (once)

**Code page**
- "I have code files in a git repository" → enter
  `https://github.com/lawrencegray-brt/intro-to-python/blob/main/README.md`
  (shows as the Launchable description) → "With container(s)" → Next.

**Container page**
- Docker Compose → "I have an existing docker-compose.yaml file" →
  "Provide GitHub/GitLab URL" → enter
  `https://github.com/lawrencegray-brt/intro-to-python/blob/main/brev/launchables/docker-compose.yml`
  → Validate → Next.

**Services page**
- "No, I don't want Jupyter" (the compose file runs its own JupyterLab).
- Under Secure Links, rename the port 8888 link to `jupyter`. No other ports.
- Next.

**Compute page**

| Instance | Disk |
|---|---|
| CPU · 4 vCPU / 16 GB | 64 GB |

**Review page**
- Name it `intro-to-python` → Create Launchable → View Deploy Page. Share that
  deploy link with students.

## Smoke test

Deploy an instance from the Launchable, then:

1. Confirm JupyterLab opens on `Start_Here.ipynb` with the week folders
   visible in the file browser.
2. Open a Week 1 notebook and run a cell.
3. Open `Week 5/.../Notebooks/requests.ipynb` and run the Deck of Cards API
   cell — it should return a deck id (this one needs the network by design).
4. Delete the test instance.

## How it behaves day to day

- **First boot** pulls the image (~2 min) and populates the `intro-to-python`
  volume from it. JupyterLab opens on `Start_Here.ipynb`.
- **Stop vs. delete:** stopping an instance keeps the volume — student edits
  survive and the next start is instant. Deleting discards edits. Tell
  students: same instance all course; stop it between sessions; download
  anything you want to keep before deleting.
- **Notebook fixes** land without a rebuild: the base service runs
  `git pull --ff-only` at every boot. Rebuild the image only when dependencies
  or entrypoints change (the workflow triggers itself on `brev/**` changes).
- **Smoke tests:** deploy with env `ITP_RUN_TESTS=1` to run `brev/test.bash`
  (if present) during the base service; output lands in
  `/intro-to-python/logs/test.log`.

## Local development

```bash
# Build the image locally (from the repo root)
docker build -f brev/images/dockerfile --target base -t ghcr.io/lawrencegray-brt/intro-python-base:latest .

# Run the stack locally
docker compose -f brev/launchables/docker-compose.yml up
# JupyterLab: http://localhost:8888
```
