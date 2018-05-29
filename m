From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skypeforlinux: gnome2 cleanup
Date: Tue, 29 May 2018 12:12:45 +0000
Message-ID: <41176.rc191400075@nixpkgs.nixlore.dev>
In-Reply-To: <41176.patch.959593d8e7ef@nixpkgs.nixlore.dev>
References: <41176@nixpkgs.nixlore.dev> <41176.patch.959593d8e7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41176#discussion_r191400075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
> @@ -22,17 +22,18 @@ let
> [...]
>      libsecret
>  
> -    gnome2.GConf
> -    gnome2.gdk_pixbuf
> -    gnome2.gtk
> -    gnome2.pango
> +    gnome3.gconf
> +    gnome3.gdk_pixbuf

Top-level `gdk_pixbuf` and `gtk2` should be used.
