From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: build shared libraries
Date: Mon, 10 Feb 2020 05:18:08 +0000
Message-ID: <79660.r355695508@nixpkgs.nixlore.dev>
In-Reply-To: <79660@nixpkgs.nixlore.dev>
References: <79660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79660#pullrequestreview-355695508
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Passes nix-review on x86_64-darwin
```
5 package are marked as broken and were skipped:
fusionInventory nix-exec nixui packagekit packagekit-qt

2 package failed to build:
crystal2nix python38Packages.nixpkgs

34 package were build:
aws-sdk-cpp bundix cabal2nix cachix dep2nix disnix go2nix haskellPackages.cachix haskellPackages.nix-paths nix nix-bundle nix-du nix-index nix-pin nix-plugins nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-serve nix-update-source nixFlakes nixUnstable nixos-generators nixpkgs-review python37Packages.nixpkgs python37Packages.pythonix python38Packages.pythonix vgo2nix vulnix
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
