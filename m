From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.persim: 0.1.1 -> 0.1.2
Date: Sun, 09 Feb 2020 20:58:08 +0000
Message-ID: <79635.r355633022@nixpkgs.nixlore.dev>
In-Reply-To: <79635@nixpkgs.nixlore.dev>
References: <79635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79635#pullrequestreview-355633022
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures are broken on master

```
[3 built (2 failed), 152 copied (785.1 MiB), 153.9 MiB DL]
error: build of '/nix/store/j7nhfzj5ig45x0c3d25qg82d45klqps2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79635
6 package failed to build:
python37Packages.persim python37Packages.ripser python37Packages.scikit-tda python38Packages.persim python38Packages.ripser python38Packages.scikit-tda

2 package built:
python27Packages.persim python27Packages.ripser
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
