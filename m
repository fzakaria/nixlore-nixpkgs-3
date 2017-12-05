From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gerbil
Date: Tue, 05 Dec 2017 17:57:49 +0000
Message-ID: <32329.rc155027136@nixpkgs.nixlore.dev>
In-Reply-To: <32329.rc154904391@nixpkgs.nixlore.dev>
References: <32329@nixpkgs.nixlore.dev> <32329.rc154904391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32329#discussion_r155027136
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/default.nix b/pkgs/development/compilers/gambit/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "gambit-${version}";
> -  version = "4.8.8-300db59";
> +  version = "4.8.8-415-g29ed48bb";

I believe 415 is OK.
