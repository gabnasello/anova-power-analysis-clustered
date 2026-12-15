# Image used by Binder (and runnable locally). Base: official Jupyter Docker Stacks image.
FROM quay.io/jupyter/base-notebook:lab-4.7.0

# base-notebook does not ship numpy/scipy/statsmodels; installing statsmodels pulls them in.
# (`math` is part of the Python standard library and needs no installation.)
COPY --chown=${NB_UID}:${NB_GID} requirements.txt /tmp/requirements.txt
RUN pip install --no-cache-dir -r /tmp/requirements.txt

COPY --chown=${NB_UID}:${NB_GID} . ${HOME}
