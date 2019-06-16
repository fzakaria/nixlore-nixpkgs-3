From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.6.2 -> 3.8.0
Date: Sun, 16 Jun 2019 01:46:22 +0000
Message-ID: <63180.rc294064492@nixpkgs.nixlore.dev>
In-Reply-To: <63180.rc294064243@nixpkgs.nixlore.dev>
References: <63180@nixpkgs.nixlore.dev> <63180.rc294064243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63180#discussion_r294064492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
> @@ -1,31 +1,83 @@
> [...]
> +    libwebp
> +    webkitgtk
>    ];
>  
> -  enableParallelBuilding = true;
> -
> -  configureFlags = [
> -    "--enable-libchamplain"

Auto features are still used quite rarely – most packages were ported as a one-off effort and not very much effort to polish the build scripts with new Meson features is being done outside the projects with very active maintainers.
