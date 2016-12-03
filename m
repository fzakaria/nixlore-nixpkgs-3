From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 11:48:06 +0000
Message-ID: <20859.rc90755863@nixpkgs.nixlore.dev>
In-Reply-To: <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev> <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#discussion_r90755863
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
> @@ -0,0 +1,62 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, glib, gtk2, gnome2, dbus_glib, gmime, libnotify, libgnome_keyring,
> +  openssl, cyrus_sasl, gnonlin, sylpheed, gob2, gettext, intltool, libglade, polkit, autoconf, automake, expect,

Why is sylpheed required? I also cannot find any reference to openssl and cyrus_sasl in the code. Please only include packages here, which are actually required.
