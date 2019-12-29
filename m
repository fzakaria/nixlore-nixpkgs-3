From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ipykernel: fix build on darwin
Date: Sun, 29 Dec 2019 09:25:17 +0000
Message-ID: <76628.r336947265@nixpkgs.nixlore.dev>
In-Reply-To: <76628@nixpkgs.nixlore.dev>
References: <76628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76628#pullrequestreview-336947265
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures don't seem to be from this bump
```
[60 built (9 failed), 535 copied (4020.9 MiB), 808.9 MiB DL]
error: build of '/nix/store/8awji19rnc7k2mygdcfg1xw9y40piyag-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/76628
2 package are marked as broken and were skipped:
ihaskell python37Packages.starfish

31 package failed to build:
python37Packages.datashader python37Packages.papermill python37Packages.robotframework-tools python37Packages.runway-python python38Packages.Nikola python38Packages.Pweave python38Packages.ansible-kernel python38Packages.colorcet python38Packages.ipywidgets python38Packages.jupyter python38Packages.jupyterhub python38Packages.jupyterhub-ldapauthenticator python38Packages.jupyterlab python38Packages.jupyterlab_launcher python38Packages.jupyterlab_server python38Packages.kmapper python38Packages.modeled python38Packages.moretools python38Packages.nbconvert python38Packages.nbdime python38Packages.nbsmoke python38Packages.nbsphinx python38Packages.notebook python38Packages.oauthenticator python38Packages.papermill python38Packages.robotframework-tools python38Packages.runway-python python38Packages.scikit-tda python38Packages.spyder python38Packages.widgetsnbextension python38Packages.zetup

50 package were built:
cq-editor jupyter python37Packages.Nikola python37Packages.Pweave python37Packages.ansible-kernel python37Packages.bash_kernel python37Packages.colorcet python37Packages.cufflinks python37Packages.dftfit python37Packages.holoviews python37Packages.hvplot python37Packages.intake python37Packages.ipykernel python37Packages.ipyparallel python37Packages.ipywidgets python37Packages.jupyter python37Packages.jupyter_console python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.jupyterlab python37Packages.jupyterlab_launcher python37Packages.jupyterlab_server python37Packages.kmapper python37Packages.modeled python37Packages.moretools python37Packages.nbconvert python37Packages.nbdime python37Packages.nbsmoke python37Packages.nbsphinx python37Packages.nbval python37Packages.notebook python37Packages.oauthenticator python37Packages.phik python37Packages.pygmo python37Packages.qtconsole python37Packages.scikit-tda spyder python37Packages.spyder-kernels python37Packages.widgetsnbextension python37Packages.zetup python38Packages.bash_kernel python38Packages.ipykernel python38Packages.ipyparallel python38Packages.jupyter_console python38Packages.nbval python38Packages.pygmo python38Packages.qtconsole python38Packages.spyder-kernels sage sageWithDoc
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
