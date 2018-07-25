From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 14:57:42 +0000
Message-ID: <44092.rc205143614@nixpkgs.nixlore.dev>
In-Reply-To: <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.patch.9fed3f64811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205143614
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -89,7 +89,7 @@ rec {
>      mips64el = { bits = 64; significantByte = littleEndian; family = "mips"; };
>  
>      powerpc  = { bits = 32; significantByte = bigEndian;    family = "power"; };
> -
> +    powerpc64le  = { bits = 64; significantByte = littleEndian;    family = "power"; };

I like speculatively including everything to illustrate the symmetries. Can you include `powerpc64` and `powerpcle` (or whatever vthey are called)?
