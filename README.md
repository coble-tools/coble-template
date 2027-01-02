# COBLE template

Build a reproducible environment from one recipe with [COBLE](https://coble-tools.github.io/coble/), and publish it from your own repository as Docker and Singularity images.

## Start your own
1. Click **Use this template** at the top of this page, then **Create a new repository**.
2. Edit `recipe.cbl`: change the environment name and list your packages.
3. Edit `validate/validate.sh` to load your packages, so you know that they work. If it needs other files, put them in the `validate` folder and add `--val-folder validate` to the `VALIDATE` line in `.github/workflows/build.yml`.
4. Push to `main`.

The [COBLE documentation](https://coble-tools.github.io/coble/) explains what can go in a recipe.

## What happens when you push to main
The **Build and publish** workflow:
1. Builds and validates the recipe with conda on Linux and Mac, Intel and ARM.
2. Builds and validates Docker and Singularity images from the exact packages that conda installed on Linux.
3. If everything passed, publishes the images as `latest`.

The exports and logs can be downloaded from the page of the run, under **Artifacts**.

If your packages are not available on a platform, the comments in `.github/workflows/build.yml` show which lines to delete.

## Release a version
When you want a permanent copy, for example for a publication:
1. Wait for the build of `main` to pass.
2. Go to **Actions**, **Release a version**, **Run workflow**, and give it a number such as `1.0.0`.

Nothing is built again. The images already published from `main` are given the version number, and a GitHub release is made with the exports attached. `latest` changes with every push, but a version stays the same.

## Get the images
The images are under **Packages** on the page of your repository, and are named after it in lower case. For this repository:

| Package | What it is |
|---|---|
| `coble-template` | Docker, for Intel/AMD and ARM |
| `coble-template-sif` | Singularity, for Intel/AMD, which is most clusters |
| `coble-template-sif-arm64` | Singularity, for ARM clusters, where `uname -m` shows `aarch64` |

```bash
# Docker
docker pull ghcr.io/coble-tools/coble-template:latest

# Singularity
singularity pull my-env.sif oras://ghcr.io/coble-tools/coble-template-sif:latest
```

For a version, use its number in place of `latest`, such as `1.0.0`. The tags starting with `main` are used by the build and can be ignored.

GitHub shows a `docker pull` command on every package. For packages with `sif` in the name, use `singularity pull` as above instead.

If other people cannot download them, the packages may be private. For each one, open the package, then **Package settings**, **Change visibility**.

## Archive it with a DOI
For a publication, [Zenodo](https://zenodo.org) keeps a permanent copy and gives it a DOI:
1. Sign in to Zenodo with GitHub, open **GitHub** in the account menu, and switch on your repository. It must be public. Do this **before** you release, as earlier releases are not archived.
2. Run **Release a version**, as above. Zenodo archives the files in the repository, including the recipe and validation script, and gives them a DOI.
3. Zenodo does not copy the images or the exports. Download the exports from the GitHub release and the Singularity image for that version, and upload them to Zenodo as a new record:
   ```bash
   singularity pull my-env-1.0.0.sif oras://ghcr.io/coble-tools/coble-template-sif:1.0.0
   ```
4. Link the two records to each other, under **Related works** on Zenodo.

Cite the DOI of the version you used.

## Build it on your own computer
```bash
conda install rachelsa::coble
coble build --recipe recipe.cbl --validate validate/validate.sh
conda activate my-env
validate.sh
```
