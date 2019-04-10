From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: add Wayland support
Date: Wed, 10 Apr 2019 21:29:15 +0000
Message-ID: <58400.rc274168430@nixpkgs.nixlore.dev>
In-Reply-To: <58400.patch.e1f802dfef27@nixpkgs.nixlore.dev>
References: <58400@nixpkgs.nixlore.dev> <58400.patch.e1f802dfef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58400#discussion_r274168430
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -13,7 +13,8 @@
>  , libmpeg2, libsamplerate, libmad
>  , libogg, libvorbis, flac, libxslt
>  , lzo, libcdio, libmodplug, libass, libbluray
> -, sqlite, mysql, nasm, gnutls, libva, libdrm, wayland
> +, sqlite, mysql, nasm, gnutls, libva, libdrm
> +, wayland, wayland-protocols, waylandpp, libxkbcommon

These should be optional now that wayland is optional
