From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.black: 19.03b0 -> 19.10b0
Date: Fri, 08 Nov 2019 21:00:01 +0000
Message-ID: <73053.c551987747@nixpkgs.nixlore.dev>
In-Reply-To: <73053@nixpkgs.nixlore.dev>
References: <73053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73053#issuecomment-551987747
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quite a bit of regressions, please look at the failed packages, pytest-black is the most important:

```
[10 built (8 failed), 186 copied (436.3 MiB), 184.2 MiB DL]
error: build of '/nix/store/ivl1whsa1c6acsq6hnbf854cndwl054m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73053
1 package are marked as broken and were skipped:
bareos

26 package failed to build:
ceph ceph-client datasette fava flexget libceph mnemosyne python37Packages.bugseverywhere python37Packages.cheroot python37Packages.cherrypy python37Packages.portend python37Packages.pyalgotrade python37Packages.pytest-black python37Packages.ws4py python37Packages.zerobin python38Packages.bugseverywhere python38Packages.cheroot python38Packages.cherrypy python38Packages.datasette python38Packages.portend python38Packages.pyalgotrade python38Packages.pyls-black python38Packages.pytest-black python38Packages.ws4py python38Packages.zerobin sambaFull

8 package were build:
git-revise python37Packages.black python37Packages.pyls-black python37Packages.stumpy python37Packages.uarray python38Packages.black python38Packages.git-revise python38Packages.uarray
```
