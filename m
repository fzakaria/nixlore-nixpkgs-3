From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elastix: 4.9.0 -> 5.0.0 (and mark unbroken)
Date: Mon, 18 Nov 2019 15:25:39 +0000
Message-ID: <71710.rc347443145@nixpkgs.nixlore.dev>
In-Reply-To: <71710.rc347107499@nixpkgs.nixlore.dev>
References: <71710@nixpkgs.nixlore.dev> <71710.rc347107499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71710#discussion_r347443145
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/elastix/default.nix b/pkgs/development/libraries/science/biology/elastix/default.nix
> @@ -2,12 +2,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname    = "elastix";
> -  pversion = "4.9.0";
> +  pversion = "5.0.0";
>    name  = "${pname}-${pversion}";
>  
>    src = fetchurl {
>      url    = "https://github.com/SuperElastix/${pname}/archive/${pversion}.tar.gz";

Good catch, thanks.
