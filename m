From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc881.unordered-containers: remove broken override
Date: Thu, 29 Aug 2019 11:53:40 +0000
Message-ID: <67650.c526151624@nixpkgs.nixlore.dev>
In-Reply-To: <67650@nixpkgs.nixlore.dev>
References: <67650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67650#issuecomment-526151624
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vaibhavsagar Should this PR and your other recent PRs (https://github.com/NixOS/nixpkgs/pull/67651, https://github.com/NixOS/nixpkgs/pull/67653, https://github.com/NixOS/nixpkgs/pull/67654, https://github.com/NixOS/nixpkgs/pull/67655, and https://github.com/NixOS/nixpkgs/pull/67657) be based on the `haskell-updates` branch instead of `master`?

@Infinisil recently left [a comment](https://github.com/NixOS/nixpkgs/pull/67438#issuecomment-525522019) explaining that any change to the `configuration-*.nix` files should probably go to the `haskell-updates` branch.
