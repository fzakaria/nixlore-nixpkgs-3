From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 3.7.3 -> 6.0.0
Date: Sun, 18 Mar 2018 11:29:19 +0000
Message-ID: <37302.rc175285737@nixpkgs.nixlore.dev>
In-Reply-To: <37302.patch.235c518853f2@nixpkgs.nixlore.dev>
References: <37302@nixpkgs.nixlore.dev> <37302.patch.235c518853f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37302#discussion_r175285737
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gecode/3.nix b/pkgs/development/libraries/gecode/3.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gecode-${version}";
> -  version = "3.7.3";
> +  version = "6.0.0";

this package is exposed as `gecode_3`. I don't think we should upgrade this file.
