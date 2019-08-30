From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.bisc: unmark as broken
Date: Fri, 30 Aug 2019 15:28:43 +0000
Message-ID: <67772.r282102037@nixpkgs.nixlore.dev>
In-Reply-To: <67772@nixpkgs.nixlore.dev>
References: <67772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67772#pullrequestreview-282102037
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Don't edit `hackage-packages.nix`. See the comment at the very top of the file.

2. If you are certain that the package actually compiles, then remove it from the list of broken packages in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml` and submit that change to the `haskell-updates` branch.
