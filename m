From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 12:51:09 +0000
Message-ID: <84573.rc410694217@nixpkgs.nixlore.dev>
In-Reply-To: <84573.rc410548086@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.rc410548086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r410694217
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -3959,6 +3959,7 @@ broken-packages:
>    - Dao
>    - dao
>    - dapi
> +  - darcs

ok, it's removed now
