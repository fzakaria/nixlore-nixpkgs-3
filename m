From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 18:57:06 +0000
Message-ID: <50741.rc234740598@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234702866@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234702866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234740598
X-GitHub-Login: Mic92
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

this is still fetchurl
