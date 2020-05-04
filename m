From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 04 May 2020 11:39:49 +0000
Message-ID: <86699.rc419374989@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#discussion_r419374989
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/all-cabal-hashes.json b/pkgs/development/haskell-modules/all-cabal-hashes.json
> @@ -0,0 +1,6 @@
> +{

Is there anyway we could get this file (and `pkgs/development/haskell-modules/cabal2nix-latest.json`) in YAML, and have a descriptive comment at the top explaining what they are for, how they are used, etc?

It is easy enough for us to guess what the file is for based on its filename and contents, but I imagine it is quite a bit harder for new users.

There are already so many files in `pkgs/development/haskell-modules/`, I'd like to try to make any new files more self-documenting.
