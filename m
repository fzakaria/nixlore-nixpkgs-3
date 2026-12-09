From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Wed, 09 Dec 2026 00:26:19 +0000
Message-ID: <531833.rc4849817398@nixpkgs.nixlore.dev>
In-Reply-To: <531833.patch.4f3009c5e489@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.patch.4f3009c5e489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4849817398
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209002619.ox9ZiHxb_Xi2fCB7Jhq9NxvkKlaoM40z6CTNlRyeV3o@z>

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

where this comes from? couldn't find version reference on the repo
