From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 1.0.0 -> 1.0.2
Date: Thu, 17 Dec 2026 11:31:24 +0000
Message-ID: <598387.rc4961446575@nixpkgs.nixlore.dev>
In-Reply-To: <598387.patch.2cb8f6fac67d@nixpkgs.nixlore.dev>
References: <598387@nixpkgs.nixlore.dev> <598387.patch.2cb8f6fac67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598387#discussion_r4961446575
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
>  
>    passthru = {
>      updateScript = ./update.sh;
> -    schema_version = 34;
> +    schema_version = 35;

I can't find 35 in [their changelog](https://github.com/AdguardTeam/AdGuardHome/compare/v1.0.0...v1.0.2#diff-1c169ea5b9b9d2c30873b3e77b43b6d1d6b2adc36e7153817989fe40fe3154e1)

Was this a mistake?
