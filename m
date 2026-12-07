From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:51:09 +0000
Message-ID: <598757.rc4826278148@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.96fa047b0d02@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.96fa047b0d02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4826278148
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207135109.1BvyMWPbDDZ_Cuxst0JuFwbTTa14yOLs9ojCMx_bXrY@z>

> diff --git a/pkgs/development/rocm-modules/10/rocgdb/default.nix b/pkgs/development/rocm-modules/10/rocgdb/default.nix
> @@ -106,7 +106,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      gpl2Plus
> +      gpl3Plus
> +      lgpl2Plus
> +      lgpl2Only
> +      bsd3
> +      bsd2
> +      mit
> +      publicDomain

Because why not? 
More seriously: upstream vendors several external dependencies with separate licenses.
