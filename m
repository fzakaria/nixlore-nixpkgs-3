From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Sat, 19 Dec 2026 23:00:17 +0000
Message-ID: <531833.rc4990359855@nixpkgs.nixlore.dev>
In-Reply-To: <531833.rc4849817398@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.rc4849817398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4990359855
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219230017.dFprsbyyfG6NqUMemcWphxj6aHevymdfOaKm0VBiTCk@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +  python3Packages,
> +  installFonts,
>  }:
>  
>  stdenvNoCC.mkDerivation {
>    pname = "yanone-kaffeesatz";
> -  version = "2004";
> +  version = "2.003-unstable-2023-12-13";

thanks, found it in the Glyphs source too
https://github.com/yanone/kaffeesatz/blob/104c0ced99e8390bf5b138c5ca6065c0f5fcc333/sources/YanoneKaffeesatz.glyphs#L58554-L58555
