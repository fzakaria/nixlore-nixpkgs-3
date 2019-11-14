From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Remove libGLU_combined
Date: Thu, 14 Nov 2019 11:26:55 +0000
Message-ID: <73261.r316884724@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261#pullrequestreview-316884724
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You cannot simply edit `pkgs/development/haskell-modules/hackage-packages.nix` manually. Any changes you make there will be lost when the generator for that file runs. Breaking changes that affect the Haskell package set must be coordinated with `cabal2nix2` to work properly.
