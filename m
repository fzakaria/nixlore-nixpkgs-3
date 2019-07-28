From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 0.20.0 -> 0.20.2
Date: Sun, 28 Jul 2019 05:33:51 +0000
Message-ID: <65421.rc307986059@nixpkgs.nixlore.dev>
In-Reply-To: <65421.patch.583a82cb2f58@nixpkgs.nixlore.dev>
References: <65421@nixpkgs.nixlore.dev> <65421.patch.583a82cb2f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65421#discussion_r307986059
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      description = "Statically typed, imperative programming language";
> -    homepage = https://nim-lang.org/;
> +    homepage = "https://nim-lang.org/";

Any particular reason for turning this into a string?
