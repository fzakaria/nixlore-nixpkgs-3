From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: 0.3.11 -> 0.4.12
Date: Thu, 31 Oct 2019 03:48:05 +0000
Message-ID: <71493.r309636116@nixpkgs.nixlore.dev>
In-Reply-To: <71493@nixpkgs.nixlore.dev>
References: <71493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71493#pullrequestreview-309636116
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty much breaks everything else:

```
51 package failed to build:
aws-c-event-stream aws-sdk-cpp bundix cabal2nix cachix common-updater-scripts crystal2nix dep2nix discover disnix disnixos fusionInventory gnome3.gnome-packagekit gnome3.gnome-software simple-scan go2nix haskellPackages.cachix haskellPackages.nix-paths hydra lispPackages.quicklisp-to-nix lispPackages.quicklisp-to-nix-system-info nix nix-bundle nix-du nix-index nix-pin nix-plugins nix-prefetch nix-prefetch-bzr nix-prefetch-cvs nix-prefetch-docker nix-prefetch-git nix-prefetch-hg nix-prefetch-scripts nix-prefetch-svn nix-review nix-serve nix-update-source nixFlakes nixUnstable nixos-generators nixui packagekit packagekit-qt python37Packages.nixpkgs python37Packages.pythonix python38Packages.nixpkgs python38Packages.pythonix system-config-printer vgo2nix vulnix

2 package were build:
aws-c-common pypi2nix

```
