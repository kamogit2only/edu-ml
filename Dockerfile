# syntax=docker/dockerfile:1
FROM mambaorg/micromamba:latest
ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /work
COPY --chown=$MAMBA_USER:$MAMBA_USER environment.yml /tmp/environment.yml
RUN micromamba install -y -n base -f /tmp/environment.yml && micromamba clean -a -y
EXPOSE 8888
CMD ["bash","-lc","jupyter lab --ip=0.0.0.0 --no-browser --LabApp.token=${JUPYTER_TOKEN:-set-a-token} --ServerApp.allow_origin='*' --ServerApp.allow_remote_access=True --NotebookApp.notebook_dir=/work"]
