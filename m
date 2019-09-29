From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.txtorcon: 19.0.0 -> 19.1.0
Date: Sun, 29 Sep 2019 12:25:05 +0000
Message-ID: <69891.r294681865@nixpkgs.nixlore.dev>
In-Reply-To: <69891@nixpkgs.nixlore.dev>
References: <69891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69891#pullrequestreview-294681865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (tahoe-lafs is broken on master)

```
[7 built (1 failed), 80 copied (303.9 MiB), 75.4 MiB DL]
error: build of '/nix/store/m62hfnbb4bc2qb77pia4n2hppi3gc9j6-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69891
1 package failed to build:
tahoe-lafs

6 package were build:
gnome-keysign magic-wormhole python27Packages.magic-wormhole python27Packages.txtorcon python37Packages.txtorcon transporter
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
