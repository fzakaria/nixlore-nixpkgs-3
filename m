From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: 4.3p -> 4.3t
Date: Wed, 20 Dec 2017 23:48:55 +0000
Message-ID: <32913.rc158165860@nixpkgs.nixlore.dev>
In-Reply-To: <32913.patch.a49c91f6552c@nixpkgs.nixlore.dev>
References: <32913@nixpkgs.nixlore.dev> <32913.patch.a49c91f6552c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32913#discussion_r158165860
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/snpeff/default.nix b/pkgs/applications/science/biology/snpeff/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    name = "snpeff-${version}";
> -  version = "4.3p";
> +  version = "4.3T";

`snpeff --help` refers to itself as `snpEff version SnpEff 4.3t (build 2017-11-24 10:18), by Pablo Cingolani`, so maybe you should keep it lowercase?
