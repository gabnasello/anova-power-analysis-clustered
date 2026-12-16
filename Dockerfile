# ---- Stage 1: keep only the notebooks, preserving their directory structure ----
FROM quay.io/jupyter/base-notebook:lab-4.7.0 AS filter
WORKDIR /tmp/src
COPY . .
RUN mkdir /tmp/out && \
    find . \( -name '.ipynb_checkpoints' -o -name '.venv' -o -name '.git' \) -prune -o \
           -type f -name '*.ipynb' -exec cp --parents {} /tmp/out/ \;

# ---- Stage 2: final image used by Binder ----
FROM quay.io/jupyter/base-notebook:lab-4.7.0

# requirements.txt is only used here and is not copied into the home folder
COPY --chown=${NB_UID}:${NB_GID} requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Only the .ipynb files (with their folders) end up in the user's home
COPY --from=filter --chown=${NB_UID}:${NB_GID} /tmp/out/ ${HOME}/