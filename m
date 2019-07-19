From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.8.3 -> 0.8.7
Date: Fri, 19 Jul 2019 18:31:22 +0000
Message-ID: <64186.rc305476264@nixpkgs.nixlore.dev>
In-Reply-To: <64186.rc303025794@nixpkgs.nixlore.dev>
References: <64186@nixpkgs.nixlore.dev> <64186.rc303025794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64186#discussion_r305476264
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -1,10 +1,11 @@
> [...]
> -, sassc, inkscape, libxml2, gnome2, gdk_pixbuf, librsvg, gtk-engine-murrine
> +, sassc, inkscape, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine
>  , cinnamonSupport ? true
>  , gnomeFlashbackSupport ? true
>  , gnomeShellSupport ? true
>  , openboxSupport ? true
>  , xfceSupport ? true
> +, mateSupport ? true, gtk3 ? null, marco ? null

I've removed these defaults, so this will inherit these values from `pkgs`.
