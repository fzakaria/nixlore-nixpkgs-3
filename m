From: "smolsheep" <smolsheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wang-fonts: init at 1.3.0
Date: Tue, 15 Dec 2026 01:54:28 +0000
Message-ID: <600243.rc4923102748@nixpkgs.nixlore.dev>
In-Reply-To: <600243.rc4894062116@nixpkgs.nixlore.dev>
References: <600243@nixpkgs.nixlore.dev> <600243.rc4894062116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600243#discussion_r4923102748
X-GitHub-Login: smolsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wang-fonts/package.nix b/pkgs/by-name/wa/wang-fonts/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  installFonts,
> +}:
> +stdenvNoCC.mkDerivation rec {

I appreciate the review and the link to the docs. Hopefully everything is up to par now.
