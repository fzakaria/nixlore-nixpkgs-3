From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: add hicolor theme
Date: Tue, 04 Jun 2019 21:01:41 +0000
Message-ID: <62674.rc290495610@nixpkgs.nixlore.dev>
In-Reply-To: <62674.patch.fbc96ad9e0b0@nixpkgs.nixlore.dev>
References: <62674@nixpkgs.nixlore.dev> <62674.patch.fbc96ad9e0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62674#discussion_r290495610
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -31,7 +31,7 @@ let
>      graphite2 gtk2 gtk3 udev ncurses wayland libglvnd vulkan-loader
>  
>      # Lutris
> -    gobjectIntrospection gdk_pixbuf pango openssl sqlite xterm libnotify procps
> +    gobjectIntrospection gdk_pixbuf hicolor-icon-theme pango openssl sqlite xterm libnotify procps

```suggestion
    gobject-introspection gdk_pixbuf hicolor-icon-theme pango openssl sqlite xterm libnotify procps
```

That's an old alias.
