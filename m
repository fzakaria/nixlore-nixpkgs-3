From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build of classy prelude yesod and esqueleto
Date: Thu, 02 May 2019 17:26:48 +0000
Message-ID: <60779.r233138188@nixpkgs.nixlore.dev>
In-Reply-To: <60779@nixpkgs.nixlore.dev>
References: <60779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60779#pullrequestreview-233138188
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please also remove those packages from the list of broken builds in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`. You'll also need to remove the `broken = true` attributes in `hackage-packages.nix`. Without those changes, users won't be able to build the fixed packages.
