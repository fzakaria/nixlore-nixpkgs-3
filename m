From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk-vnc:_0.9.0_=E2=86=92_1.0.0?=
Date: Thu, 22 Aug 2019 21:05:50 +0000
Message-ID: <67255.rc316885026@nixpkgs.nixlore.dev>
In-Reply-To: <67255.patch.d63ebd4119a4@nixpkgs.nixlore.dev>
References: <67255@nixpkgs.nixlore.dev> <67255.patch.d63ebd4119a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67255#discussion_r316885026
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gtk-vnc/default.nix b/pkgs/tools/admin/gtk-vnc/default.nix
> @@ -1,29 +1,59 @@
> [...]
> +    vala
> +    gettext
> +    perl # for pod2man
>    ];
>  
> -  configureFlags = [
> -    "--with-examples"
> +  buildInputs = [

[gdk-pixbuf](https://gitlab.gnome.org/GNOME/gtk-vnc/blob/v1.0.0/meson.build#L80), [zlib](https://gitlab.gnome.org/GNOME/gtk-vnc/blob/v1.0.0/meson.build#L90)?
