From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.0.9 -> 2018-11-04
Date: Wed, 07 Nov 2018 19:06:09 +0000
Message-ID: <49860.rc231637466@nixpkgs.nixlore.dev>
In-Reply-To: <49860.rc231449060@nixpkgs.nixlore.dev>
References: <49860@nixpkgs.nixlore.dev> <49860.rc231449060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49860#discussion_r231637466
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -1,36 +1,38 @@
> [...]
> +, xz
> +}:
>  
> -let
> -  version = "4.0.9";
> -in
>  stdenv.mkDerivation rec {
> +  version = "2018-11-04";

Good point!  Based on the guidelines, I put the `unstable` in the package name, not version, but :+1:
