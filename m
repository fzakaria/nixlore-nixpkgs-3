From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 30 Jan 2020 06:25:03 +0000
Message-ID: <78341.r350602670@nixpkgs.nixlore.dev>
In-Reply-To: <78341@nixpkgs.nixlore.dev>
References: <78341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341#pullrequestreview-350602670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

been busy with real life
```
[33 built (4 failed), 1251 copied (7792.9 MiB), 1218.9 MiB DL]
error: build of '/nix/store/axgh4d9gnwak3l97jfk22qhnz940pqga-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78341
4 package failed to build:
python27Packages.sphinxcontrib-spelling python27Packages.spyder python38Packages.paperwork-backend sasview

22 package built:
mwic paperwork python27Packages.diff_cover python27Packages.pamqp python27Packages.pyenchant python27Packages.pylint python27Packages.pyls-isort python27Packages.pyspread python27Packages.pytest-pylint python27Packages.python-language-server python27Packages.rabbitpy python27Packages.soco python27Packages.sopel python37Packages.paperwork-backend python37Packages.pyenchant python37Packages.sopel python37Packages.sphinxcontrib-spelling python38Packages.pyenchant python38Packages.sopel python38Packages.sphinxcontrib-spelling retext uberwriter
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
