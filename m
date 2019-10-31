From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.7.90 -> 1.7.200
Date: Thu, 31 Oct 2019 05:39:54 +0000
Message-ID: <71488.r309657796@nixpkgs.nixlore.dev>
In-Reply-To: <71488@nixpkgs.nixlore.dev>
References: <71488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71488#pullrequestreview-309657796
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pretty much breaks everything, don't commit

```
error: build of '/nix/store/j17pylqn4dmvgdbhcld55gmn23xynmf5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71488
2 package are marked as broken and were skipped:
nix-exec osquery

49 package failed to build:
bundix cabal2nix cachix common-updater-scripts crystal2nix dep2nix discover disnix disnixos fusionInventory gnome3.gnome-packagekit gnome3.gnome-software simple-scan go2nix haskellPackages.cachix haskellPackages.nix-paths hydra lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-bundle nix-du nix-index nix-pin nix-plugins nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-review nix-serve nix-update-source nixFlakes nixUnstable nixos-generators nixui packagekit packagekit-qt python37Packages.nixpkgs python37Packages.pythonix python38Packages.nixpkgs python38Packages.pythonix system-config-printer vgo2nix vulnix

2 package were build:
aws-sdk-cpp pypi2nix
```
