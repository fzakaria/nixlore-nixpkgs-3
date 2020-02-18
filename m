From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruamel: moved from bitbucket to sourceforge
Date: Tue, 18 Feb 2020 05:54:21 +0000
Message-ID: <80400.r360084715@nixpkgs.nixlore.dev>
In-Reply-To: <80400@nixpkgs.nixlore.dev>
References: <80400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80400#pullrequestreview-360084715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM

failures are broken on master
```
[108 built (7 failed), 119 copied (487.2 MiB), 79.0 MiB DL]
error: build of '/nix/store/f6xl6x97h8k48ly5zsca4l519jzrpkbl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80400
3 package marked as broken and skipped:
bonfire invoice2data python37Packages.mailman-web

7 package failed to build:
ape ntfy python27Packages.ansible-lint python27Packages.secure python37Packages.intake python38Packages.intake topydo

99 package built:
ansible-lint aws-sam-cli azure-cli backblaze-b2 buku cookiecutter csvs-to-sqlite deja-dup devpi-client devpi-server duplicity duply fdroidserver home-assistant home-assistant-cli http-prompt httpie khard lexicon mailman-web mautrix-telegram mitmproxy paperless papis python27Packages.arrow python27Packages.conda python27Packages.cookiecutter python27Packages.dateparser python27Packages.jinja2_time python27Packages.maya python27Packages.python-binance rainbowstream python27Packages.ruamel_yaml python27Packages.ruamel_yaml_clib python27Packages.stravalib python27Packages.strictyaml python37Packages.Nikola python37Packages.arrow python37Packages.conda python37Packages.dateparser python37Packages.dftfit python37Packages.django-q python37Packages.drf-yasg python37Packages.flask-common python37Packages.habanero python37Packages.httpbin python37Packages.hyperkitty python37Packages.ics python37Packages.jinja2_time python37Packages.jupyter-repo2docker python37Packages.knack python37Packages.lammps-cython python37Packages.mautrix python37Packages.maya python37Packages.mesa python37Packages.monty python37Packages.nvchecker python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.pytest-httpbin python37Packages.python-binance python37Packages.rainbowstream python37Packages.ruamel_yaml python37Packages.ruamel_yaml_clib python37Packages.secure python37Packages.stravalib python37Packages.strictyaml python37Packages.sumo python37Packages.vcrpy python38Packages.ansible-lint python38Packages.conda python38Packages.csvs-to-sqlite python38Packages.dateparser python38Packages.dftfit python38Packages.drf-yasg python38Packages.flask-common python38Packages.habanero python38Packages.httpbin python38Packages.jupyter-repo2docker python38Packages.knack python38Packages.lammps-cython python38Packages.maya python38Packages.monty python38Packages.nvchecker python38Packages.papis python38Packages.pymatgen python38Packages.pymatgen-lammps python38Packages.pytest-httpbin python38Packages.python-binance python38Packages.ruamel_yaml python38Packages.ruamel_yaml_clib python38Packages.secure python38Packages.strictyaml python38Packages.sumo python38Packages.vcrpy rapid-photo-downloader watson webmacs whipper
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
