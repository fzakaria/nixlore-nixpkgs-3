From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.27 -> 2.0.0
Date: Tue, 22 Dec 2026 14:29:10 +0000
Message-ID: <605720.rc5018682597@nixpkgs.nixlore.dev>
In-Reply-To: <605720.patch.908bafac5587@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev> <605720.patch.908bafac5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720#discussion_r5018682597
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142910.Xt1RPEwWdENWrhiy_RHqJ-uWWFqlDZ8vl0q_wzf-eHU@z>

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
> @@ -196,6 +253,11 @@ buildNpmPackage (finalAttrs: {
>        Br1ght0ne
>        wrench-exile-legacy
>      ];
> -    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"

x86_64-darwin support has been dropped in nixpkgs
```suggestion
```
