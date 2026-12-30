# LaTeX devcontainer images, in two variants:
#   paper   articles and journal or conference papers
#   beamer  everything in paper, plus slides and course material
# TeX packages are whitelisted in packages/; nothing else is added to the basic scheme.
FROM texlive/texlive:latest-basic AS paper

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates curl ghostscript git inkscape less make openssh-client sudo zip \
        python3 python3-pip python3-reportlab \
        libfile-homedir-perl libunicode-linebreak-perl libyaml-tiny-perl \
    && rm -rf /var/lib/apt/lists/*

COPY packages/paper.txt /tmp/packages.txt
RUN tlmgr update --self \
    && tlmgr install $(grep -v '^#' /tmp/packages.txt) \
    && tlmgr path add

# The base image already has a user with uid 1000; it becomes vscode.
RUN existing="$(id -nu 1000)" \
    && usermod --login vscode --home /home/vscode --move-home --shell /bin/bash "$existing" \
    && groupmod --new-name vscode "$(id -gn vscode)" \
    && echo 'vscode ALL=(root) NOPASSWD:ALL' > /etc/sudoers.d/vscode \
    && chmod 0440 /etc/sudoers.d/vscode
USER vscode

FROM paper AS beamer

USER root
COPY packages/beamer.txt /tmp/packages.txt
RUN tlmgr install $(grep -v '^#' /tmp/packages.txt) \
    && tlmgr path add
USER vscode
