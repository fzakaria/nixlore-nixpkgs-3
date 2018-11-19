From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 17:03:59 +0000
Message-ID: <50741.rc234702866@nixpkgs.nixlore.dev>
In-Reply-To: <50741.patch.f87b172891aa@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.patch.f87b172891aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234702866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/default.nix b/pkgs/development/compilers/gerbil/default.nix
> @@ -1,12 +1,12 @@
> [...]
>  
>  callPackage ./build.nix {
> -  version = "0.13";
> -  git-version = "0.13";
> +  version = "0.14";
> +  git-version = "0.14";
>    GAMBIT = gambit;
>    SRC = fetchurl {

Why not use `fetchFromGitHub`?
