From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.pytest_3: drop
Date: Mon, 12 Aug 2019 20:08:51 +0000
Message-ID: <66376.r273921414@nixpkgs.nixlore.dev>
In-Reply-To: <66376@nixpkgs.nixlore.dev>
References: <66376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66376#pullrequestreview-273921414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (1 broken on master)
diff LGTM
most binaries seem to work

```
[22 built (1 failed), 64 copied (129.0 MiB), 41.5 MiB DL]
error: build of '/nix/store/c72p5sradqfdlz9q4gxdc39yys1gwby0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66376
1 package failed to build:
python37Packages.sunpy

18 package were build:
bonfire datasette python27Packages.click-default-group python27Packages.fastpair python27Packages.modeled python27Packages.moretools python27Packages.robotframework-tools python27Packages.zeep python27Packages.zetup python37Packages.click-default-group python37Packages.fastpair python37Packages.matchpy python37Packages.modeled python37Packages.moretools python37Packages.pysonos python37Packages.robotframework-tools python37Packages.zeep python37Packages.zetup
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
