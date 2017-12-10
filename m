From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: 3.21 -> 3.23.2
Date: Sun, 10 Dec 2017 11:16:17 +0000
Message-ID: <32535.rc155944550@nixpkgs.nixlore.dev>
In-Reply-To: <32535.patch.d5d7220770dd@nixpkgs.nixlore.dev>
References: <32535@nixpkgs.nixlore.dev> <32535.patch.d5d7220770dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32535#discussion_r155944550
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hhvm/default.nix b/pkgs/development/compilers/hhvm/default.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation rec {
>    name    = "hhvm-${version}";
> -  version = "3.21";
> +  version = "3.23";

Could you declare the actual version, `3.23.2`, and use `rev = "HHVM-${version}"` below?
