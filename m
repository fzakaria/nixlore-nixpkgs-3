From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: fix build on darwin
Date: Thu, 14 Nov 2019 16:36:56 +0000
Message-ID: <73391.r317096394@nixpkgs.nixlore.dev>
In-Reply-To: <73391@nixpkgs.nixlore.dev>
References: <73391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73391#pullrequestreview-317096394
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failures broken on master)
diff LGTM

```
[29 built (4 failed), 243 copied (814.0 MiB), 232.0 MiB DL]
error: build of '/nix/store/gjgwl4sa77d1xqhxy5956v6v9lqpdzym-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73391
1 package are marked as broken and were skipped:
bareos

6 package failed to build:
ceph ceph-client libceph python38Packages.datasette python38Packages.pyls-black sambaFull

28 package were build:
datasette fava flexget git-revise mnemosyne python37Packages.black python37Packages.bugseverywhere python37Packages.cheroot python37Packages.cherrypy python37Packages.portend python37Packages.pyalgotrade python37Packages.pyls-black python37Packages.pytest-black python37Packages.stumpy python37Packages.uarray python37Packages.ws4py python37Packages.zerobin python38Packages.black python38Packages.bugseverywhere python38Packages.cheroot python38Packages.cherrypy python38Packages.git-revise python38Packages.portend python38Packages.pyalgotrade python38Packages.pytest-black python38Packages.uarray python38Packages.ws4py python38Packages.zerobin
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
