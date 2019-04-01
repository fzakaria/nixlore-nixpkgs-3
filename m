From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Mon, 01 Apr 2019 03:01:48 +0000
Message-ID: <58634.rc270705510@nixpkgs.nixlore.dev>
In-Reply-To: <58634.rc270685505@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.rc270685505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270705510
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/deepin-wm/default.nix b/pkgs/desktops/deepin/deepin-wm/default.nix
> @@ -1,49 +1,56 @@
> [...]
> +    deepin-desktop-schemas
> +    deepin-menu
>      deepin-mutter
>      deepin-wallpapers
> -    deepin-desktop-schemas
> -    hicolor-icon-theme
> +    gnome3.gnome-desktop
> +    gnome3.libgee

Done.
