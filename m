From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bleach: add implicit setuptools dependency
Date: Thu, 03 Oct 2019 03:45:43 +0000
Message-ID: <70006.r296629711@nixpkgs.nixlore.dev>
In-Reply-To: <70006@nixpkgs.nixlore.dev>
References: <70006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70006#pullrequestreview-296629711
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (4 broken on master)
diff LGTM
fixes original issue

```
[37 built (4 failed), 196 copied (1955.2 MiB), 494.0 MiB DL]
error: build of '/nix/store/42yn16xxfdjn6dhyrkx7qvqa55vw7dq0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70006
2 package are marked as broken and were skipped:
ihaskell python27Packages.spyder

4 package failed to build:
python27Packages.cufflinks python37Packages.cufflinks python37Packages.datashader python37Packages.starfish

64 package were build:
isso jupyter matrix-synapse python27Packages.ansible-kernel python27Packages.bleach python27Packages.colorcet python27Packages.holoviews python27Packages.hvplot python27Packages.ipywidgets python27Packages.jupyter python27Packages.kmapper python27Packages.mezzanine python27Packages.modeled python27Packages.moretools python27Packages.nbconvert python27Packages.nbsmoke python27Packages.nbsphinx python27Packages.notebook python27Packages.readme python27Packages.readme_renderer python27Packages.restview python27Packages.robotframework-tools python27Packages.runway-python python27Packages.twine python27Packages.widgetsnbextension python27Packages.zetup python37Packages.Nikola python37Packages.Pweave python37Packages.ansible-kernel python37Packages.bleach python37Packages.colorcet python37Packages.fints python37Packages.holoviews python37Packages.hvplot python37Packages.intake python37Packages.ipywidgets python37Packages.jupyter python37Packages.jupyterhub python37Packages.jupyterhub-ldapauthenticator python37Packages.jupyterlab python37Packages.jupyterlab_launcher python37Packages.jupyterlab_server python37Packages.kmapper python37Packages.mezzanine python37Packages.modeled python37Packages.moretools python37Packages.nbconvert python37Packages.nbsmoke python37Packages.nbsphinx python37Packages.notebook python37Packages.oauthenticator python37Packages.readme python37Packages.readme_renderer python37Packages.restview python37Packages.robotframework-tools python37Packages.runway-python python37Packages.scikit-tda spyder python37Packages.toggl-cli python37Packages.twine python37Packages.widgetsnbextension python37Packages.zetup sage sageWithDoc
```
trackpy PR #70223
cufflinks PR #70220

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
