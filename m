From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kochi-substitute: use installFonts, finalAttrs
Date: Thu, 31 Dec 2026 00:50:39 +0000
Message-ID: <609185.rc5104672317@nixpkgs.nixlore.dev>
In-Reply-To: <609185.patch.f9a0cf52316a@nixpkgs.nixlore.dev>
References: <609185@nixpkgs.nixlore.dev> <609185.patch.f9a0cf52316a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609185#discussion_r5104672317
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kochi-substitute/package.nix b/pkgs/by-name/ko/kochi-substitute/package.nix
> @@ -1,43 +1,41 @@
> [...]
> +    hash = "sha256-biMRzY6ICpMo5NPu80ocHwJPyH+6Dc4Xeg4VhKc2D+o=";
>    };
>  
>    src2 = fetchurl {
> -    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${version}-15_all.deb";
> -    sha256 = "91ce6c993a3a0f77ed85db76f62ce18632b4c0cbd8f864676359a17ae5e6fa3c";
> +    url = "mirror://debian/pool/main/t/ttf-kochi/ttf-kochi-mincho_${finalAttrs.version}-15_all.deb";
> +    sha256 = "sha256-kc5smTo6D3fthdt29izhhjK0wMvY+GRnY1mheuXm+jw=";

nit: hash
