From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Fri, 20 Feb 2026 00:20:53 +0000
Message-ID: <473285.rc2830771323@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2830771323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260220002053.y9AhWTdjjJcs8_YdDwONKREwAjDzq12w_U-EKHOjVeY@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  makeWrapper,
> +  jre_headless,

Can we use use jre minimal? You can find the deps with jdeps.
