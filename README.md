# devcontainers

my devcontainers, `siakhooi/devcontainer:<tag>`

## Usage

```
$ docker run -it --rm  -v /path/to/custom-init-scripts:/opt/devcontainer/entrypoint.d siakhooi/devcontainer:base-ubuntu2404  bash
```

### Directories in container for Customization

* `/opt/devcontainer/entrypoint.d` - to be mounted by user to add custom init logic
* `/opt/devcontainer/bashrc.d` - to be mounted by user to add custom shell logic
* `/opt/devcontainer/check-binaries` - to be mounted by user to add custom binaries list to check

## Deliverables

* https://hub.docker.com/r/siakhooi/devcontainer

## List of Images

| Image Tag       | Upgrade To      | Delete Date | Component Expired Dates                                         |
| --------------- | --------------- | ----------- | --------------------------------------------------------------- |
| base-ubuntu2404 | base-ubuntu2604 | 2029-May    | 2029-May (ubuntu2404)                                           |
| base-ubuntu2604 | -               | -           | 2031-May (ubuntu2604)                                           |
| base-fedora43   | base-fedora44   | 2026-Dec    | 2026-Dec (fedora43)                                             |
| base-fedora44   | base-fedora45   | 2027-Jun    | 2027-Jun (fedora44)                                             |
| base-fedora45   | -               | -           | 2027-Dec (fedora45)                                             |
| deb2404         | deb2604         | 2029-May    | 2029-May (ubuntu2404)                                           |
| deb2604         | -               | -           | 2031-May (ubuntu2604)                                           |
| nfpm            | -               | -           | 2031-May (ubuntu2604)                                           |
| repoctl         | -               | -           | 2031-May (ubuntu2604)                                           |
| rpm43           | rpm44           | 2026-Dec    | 2026-Dec (fedora43)                                             |
| rpm44           | rpm45           | 2027-Jun    | 2027-Jun (fedora44)                                             |
| rpm45           | -               | -           | 2027-Dec (fedora45)                                             |
| jdk21           | jdk25_2604      | 2029-May    | 2029-May (ubuntu2404), 2029-Dec (jdk21)                         |
| jdk25           | jdk25_2604      | 2029-May    | 2029-May (ubuntu2404), 2031-Sep (jdk25)                         |
| jdk25_2604      | -               | -           | 2031-May (ubuntu2604), 2031-Sep (jdk25)                         |
| nodejs24        | nodejs26        | 2028-Apr    | 2029-May (ubuntu2404), 2028-Apr (nodejs24)                      |
| nodejs26        | -               | -           | 2031-May (ubuntu2604), 2029-Apr (nodejs26)                      |
| go126           | go127           | 2027-Feb    | 2029-May (ubuntu2404), 2027-Feb (go126)                         |
| go126_2604      | go127           | 2027-Feb    | 2031-May (ubuntu2604), 2027-Feb (go126)                         |
| go127           | -               | -           | 2031-May (ubuntu2604), 2027-Aug (go127)                         |
| dart            | -               | -           | 2031-May (ubuntu2604)                                           |
| python314       | python315       | 2027-Oct    | 2029-May (ubuntu2404), 2026-Oct (python 3.10)                   |
| python315       | -               | -           | 2031-May (ubuntu2604), 2027-Oct (python 3.11)                   |
| jupyter312      | -               | -           | 2029-May (ubuntu2404), 2028-Oct (python 3.12), 2029-Sep (jdk17) |
| minizinc        | minizinc_2604   | 2029-May    | 2029-May (ubuntu2404)                                           |
| minizinc_2604   | -               | -           | 2031-May (ubuntu2604)                                           |
| latex           | -               | -           | 2029-May (ubuntu2404), 2030-Oct (python 3.14)                   |
| gcloud          | -               | -           | -                                                               |

### Images Tree

```
.
├── gcloud
├── ubuntu:24.04
│   └── base-ubuntu2404
│       ├── deb2404
│       ├── jdk21
│       ├── jdk25
│       ├── go126
│       ├── python314
│       ├── jupyter312
│       ├── nodejs24
│       ├── latex
│       └── minizinc
├── ubuntu:26.04
│   └── base-ubuntu2604
│       ├── nfpm
│       ├── repoctl
│       ├── jdk25_2604
│       ├── go126_2604
│       ├── go127
│       ├── dart
│       ├── nodejs26
│       ├── python315
│       ├── minizinc_2604
│       └── deb2604
├── fedora:45
│   └── base-fedora45
│       └── rpm45
├── fedora:43
│   └── base-fedora43
│       └── rpm43
└── fedora:44
    └── base-fedora44
        └── rpm44

```

### Base

| Component       | type           | base-ubuntu2404 | base-ubuntu2604 | base-fedora43 | base-fedora44 | base-fedora45 | Remark                 |
| --------------- | -------------- | --------------- | --------------- | ------------- | ------------- | ------------- | ---------------------- |
| tar             | compression    | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| gzip            | compression    | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| sed             | stream editor  | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| awk             | stream editor  | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| grep            | matching       | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| sha256sum       | crypto         | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| sha512sum       | crypto         | (baseimage)     | (baseimage)     | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| curl            | http           | apt             | apt             | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| gnupg           | crypto         | apt             | apt             | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| vi/vim          | editor         | apt             | apt             | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| bzip2           | compression    | apt             | apt             | (baseimage)   | (baseimage)   | (baseimage)   |                        |
| ca-certificates | crypto         | apt             | apt             | -             | -             | -             |                        |
| sudo            | admin          | apt             | apt             | dnf           | (baseimage)   | (baseimage)   |                        |
| zip             | compression    | apt             | apt             | dnf           | dnf           | dnf           |                        |
| unzip           | compression    | apt             | apt             | dnf           | dnf           | dnf           |                        |
| nano            | editor         | apt             | apt             | dnf           | dnf           | dnf           |                        |
| neovim          | editor         | apt             | apt             | dnf           | dnf           | dnf           |                        |
| make            | build          | apt             | apt             | dnf           | dnf           | dnf           |                        |
| just            | build          | curl            | curl            | curl          | curl          | curl          |                        |
| git             | source control | apt             | apt             | dnf           | dnf           | dnf           |                        |
| git-lfs         | git lfs        | apt             | apt             | dnf           | dnf           | dnf           |                        |
| tree            | file           | apt             | apt             | dnf           | dnf           | dnf           |                        |
| wget            | http           | apt             | apt             | dnf           | dnf           | dnf           |                        |
| ack             | matching       | apt             | apt             | dnf           | dnf           | dnf           |                        |
| openssl         | crypto         | apt             | -               | dnf           | dnf           | dnf           |                        |
| docker          | container      | apt             | apt             | dnf           | dnf           | dnf           |                        |
| podman          | container      | apt             | apt             | dnf           | dnf           | dnf           |                        |
| man             | help           | apt             | apt             | dnf           | dnf           | dnf           |                        |
| gh              | github cli     | apt             | apt             | dnf           | dnf           | dnf           | with completion        |
| yq              | stream editor  | curl            | curl            | curl          | curl          | curl          | with completion        |
| jq              | stream editor  | curl            | curl            | curl          | curl          | curl          |                        |
| actionlint      | linter         | curl            | curl            | curl          | curl          | curl          |                        |
| act             | runner         | curl            | curl            | curl          | curl          | curl          |                        |
| fzf             | finder         | curl            | curl            | curl          | curl          | curl          |                        |
| json2table      | utilities      | apt             | apt             | dnf           | dnf           | dnf           |                        |
| siakhooi-devy   | utilities      | apt             | apt             | dnf           | dnf           | dnf           | incl siakhooi-devutils |
| ssh             | remote         | apt             | apt             | -             | -             | -             | dnf provided by ?      |
| shfmt           | shell format   | curl            | curl            | curl          | curl          | curl          |                        |
| shellcheck      | linting        | apt             | apt             | dnf           | dnf           | dnf           |                        |
| jv              | json viewer    | todo            | todo            | todo          | todo          | todo          |                        |
| httpie          | http client    | todo            | todo            | todo          | todo          | todo          |                        |
| siakhooi-buildo | utilities      | todo            | todo            | todo          | todo          | todo          |                        |
| siakhooi-ore    | utilities      | todo            | todo            | todo          | todo          | todo          |                        |
| pinentry        | crypto         | todo            | todo            | todo          | todo          | todo          |                        |
| xmlstarlet      | utilities      | todo            | todo            | todo          | todo          | todo          |                        |

### Cloud Tooling

| Component       | type           | gcloud | Remark                 |
| --------------- | -------------- | ------ | ---------------------- |
| gcloud          | cloud cli      | (base) |                        |
| just            | build          | curl   |                        |
| docker          | container      | apt    |                        |
| curl            | http           | apt    |                        |
| gnupg           | crypto         | apt    |                        |
| ca-certificates | crypto         | apt    |                        |
| git             | source control | apt    |                        |
| siakhooi-devy   | utilities      | apt    | incl siakhooi-devutils |
| json2table      | utilities      | apt    |                        |
| sudo            | admin          | apt    |                        |
| zip             | compression    | apt    |                        |
| unzip           | compression    | apt    |                        |
| make            | build          | apt    |                        |
| wget            | http           | apt    |                        |

### Repo Tooling

| Component        | type       | repoctl   | Remark          |
| ---------------- | ---------- | --------- | --------------- |
| pyenv            | -          | git clone |
| pyenv-virtualenv | -          | git clone |
| python 3.14      | -          | pyenv     |
| copier           | -          | pip       |
| glab             | gitlab cli | curl      | with completion |

### bash

| Component   | type      | deb2404 | deb2604 | rpm43       | rpm44       | rpm45       | nfpm |
| ----------- | --------- | ------- | ------- | ----------- | ----------- | ----------- | ---- |
| dpkg-dev    | deb build | apt     | apt     | -           | -           | -           |      |
| fakeroot    | deb build | apt     | apt     | -           | -           | -           |      |
| rpm-sign    | rpm build | -       | -       | dnf         | dnf         | dnf         |      |
| rpmdevtools | rpm build | -       | -       | dnf         | dnf         | dnf         |      |
| rpmlint     | rpm build | -       | -       | dnf         | dnf         | dnf         |      |
| bats        | testing   | apt     | apt     | dnf         | dnf         | dnf         | apt  |
| pandoc      | manpage   | apt     | apt     | dnf         | dnf         | dnf         | apt  |
| rpm         | rpm build | -       | -       | (baseimage) | (baseimage) | (baseimage) | apt  |
| nfpm        | packager  | -       | -       | -           | -           | -           | apt  |

### nodejs

| Component | type     | nodejs24 | nodejs26 |
| --------- | -------- | -------- | -------- |
| nvm       | env      | curl     | curl     |
| node 24   | lang     | nvm      | -        |
| node 26   | lang     | -        | nvm      |
| yarn      | build    | npm      | npm      |
| firebase  | firebase | npm      | npm      |

### java

| Component       | type     | jdk21 | jdk25 | jdk25_2604 |
| --------------- | -------- | ----- | ----- | ---------- |
| jdk 21          | lang     | curl  | -     | -          |
| jdk 25          | lang     | -     | curl  | curl       |
| maven           | build    | curl  | curl  | curl       |
| gradle          | build    | curl  | curl  | curl       |
| spring-boot-cli | build    | curl  | curl  | curl       |
| groovy          | lang     | curl  | curl  | curl       |
| jacoco          | coverage | todo  | todo  | todo       |

### go

| Component     | type      | go126 | go126_2604 | go127 |
| ------------- | --------- | ----- | ---------- | ----- |
| go 1.26       | lang      | curl  | curl       | -     |
| go 1.27       | lang      | -     | -          | curl  |
| golangci-lint | quality   | curl  | curl       | curl  |
| goreleaser    | deploy    | curl  | curl       | curl  |
| gofumpt       | formatter | curl  | curl       | curl  |
| dlv           | debugger  | go    | go         | go    |
| gopls         | lang      | go    | go         | go    |

### python

| Component        | type      | python314 | python315 |
| ---------------- | --------- | --------- | --------- |
| locales          | env       | apt       | apt       |
| pyenv            | env       | git clone | git clone |
| pyenv-virtualenv | env       | git clone | git clone |
| python 3.10      | lang      | pyenv     | -         |
| python 3.11      | lang      | pyenv     | pyenv     |
| python 3.12      | lang      | pyenv     | pyenv     |
| python 3.13      | lang      | pyenv     | pyenv     |
| python 3.14      | lang      | pyenv     | pyenv     |
| python 3.15      | lang      | -         | pyenv     |
| poetry           | lang      | pip       | pip       |
| tox              | test      | pip       | pip       |
| uv               | ppm       | -         | pip       |

### Others

| Component             | minizinc | minizinc_2604 | latex     | remark            |
| --------------------- | -------- | ------------- | --------- | ----------------- |
| minizinc              | curl     | curl          |           |
| texlive               | -        | -             | wget      |
| fontconfig            | -        | -             | apt       |
| pdfinfo               | -        | -             | apt       |
| pyenv                 | -        | -             | git clone |
| pyenv-virtualenv      | -        | -             | git clone |
| python 3.14           | -        | -             | pyenv     |
| pypinyin              | -        | -             | pip       |
| PyYAML                | -        | -             | pip       |
| ctex                  | -        | -             | tlmgr     |
| titlesec              | -        | -             | tlmgr     |
| fonts-arphic-bkai00mp | -        | -             | apt       | AR PL KaitiM Big5 |
| fonts-noto-cjk        | -        | -             | apt       | Noto Serif CJK SC |

### Jupyter AI

| Component           | type | jupyter312 | Remark              |
| ------------------- | ---- | ---------- | ------------------- |
| openjdk-17-jdk      |      | apt        | required by pyspark |
| pyenv               |      | git clone  |
| pyenv-virtualenv    |      | git clone  |
| python 3.12         |      | pyenv      |
| ipykernel           |      | pip        |
| papermill           |      | pip        |
| jupyterlab          |      | pip        |
| pyarrow             |      | pip        |
| pandas              |      | pip        |
| pyspark             |      | pip        |
| numpy               |      | pip        |
| tensorflow          |      | pip        |
| tf2onnx             |      | pip        |
| onnx                |      | pip        |
| scikit-learn        |      | pip        |
| matplotlib          |      | pip        |
| importlib_resources |      | pip        |
| lightning           |      | pip        |
| kaggle              |      | pip        |
| kagglehub           |      | pip        |

### Others

| Component        | type      |
| ---------------- | --------- |
| qlty             | quality   |
| sonar            | quality   |
| kubectl          | container |
| helm             | container |
| helm-unit-test   | container |
| kind             | container |

[![Wise](https://img.shields.io/badge/Funding-Wise-33cb56.svg?logo=wise)](https://wise.com/pay/me/siakn3)

![visitors](https://hit-tztugwlsja-uc.a.run.app/?outputtype=badge&counter=ghmd-devcontainers)
