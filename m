From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.9.1 -> 5.1.1
Date: Tue, 01 Oct 2019 15:25:06 +0000
Message-ID: <69673.r295691125@nixpkgs.nixlore.dev>
In-Reply-To: <69673@nixpkgs.nixlore.dev>
References: <69673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69673#pullrequestreview-295691125
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in 6 packages, they build on master:

```
[20 built (3 failed), 511 copied (3775.5 MiB), 436.6 MiB DL]
error: build of '/nix/store/myihyipwrbvnzm2dnghjas1bwi10gr5m-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69673
1 package are marked as broken and were skipped:
devpi-client

6 package failed to build:
clj-kondo graalvm8 python27Packages.hglib python27Packages.hgsvn python37Packages.hglib reposurgeon

16 package were build:
cabal2nix dep2nix gitAndTools.git-remote-hg gitAndTools.gitFastExport hound hydra jvmci8 mbed-cli mercurial mercurialFull mx nbstripout nix-prefetch-hg nix-prefetch-scripts nix-update-source pypi2nix
```
