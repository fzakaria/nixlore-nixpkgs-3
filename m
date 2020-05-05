From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 05 May 2020 00:49:16 +0000
Message-ID: <86699.rc419810102@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r419810102
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/all-cabal-hashes.json b/pkgs/development/haskell-modules/all-cabal-hashes.json
> @@ -0,0 +1,6 @@
> +{
> +    "owner": "commercialhaskell",
> +    "repo": "all-cabal-hashes",

One more thing here:

`all-cabal-hashes` is already in nixpkgs in `pkgs/data/misc/hackage/default.nix`.  Is there some reason to have it here as well?
