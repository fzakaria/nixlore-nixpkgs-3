From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 01:51:01 +0000
Message-ID: <84573.rc410548086@nixpkgs.nixlore.dev>
In-Reply-To: <84573.r395869866@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.r395869866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r410548086
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -3959,6 +3959,7 @@ broken-packages:
>    - Dao
>    - dao
>    - dapi
> +  - darcs

As long as `darcs` is working now with the changes in this PR, it doesn't need to be in this list.
