From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025-2 -> 2026
Date: Thu, 03 Dec 2026 12:23:05 +0000
Message-ID: <596822.rc4784599719@nixpkgs.nixlore.dev>
In-Reply-To: <596822.patch.223d6fa98d27@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev> <596822.patch.223d6fa98d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822#discussion_r4784599719
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203122305.lyMFrmW57JzJs1ypR8yVnG8rBfZhdqZNto9VAmXLiFs@z>

> diff --git a/pkgs/by-name/ve/verit/package.nix b/pkgs/by-name/ve/verit/package.nix
> @@ -2,23 +2,21 @@
> [...]
>    bison,
>  }:
>  
> -gccStdenv.mkDerivation {
> +gccStdenv.mkDerivation (finalAttrs: {
>    pname = "veriT";
> -  version = "2021.06.2";
> +  version = "2026.05";

Please separate this out into a separate commit, specifically just for the verit package. Also the isabelle-linter update needs to be in a separate commit too, like the original PR. Also, please credit @jvanbruegge if you can, with a Co-Authored-By tag.
