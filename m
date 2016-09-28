From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:25:20 +0000
Message-ID: <17670.rc80864924@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.1852627e174c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80864924
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
> @@ -0,0 +1,81 @@
> +{ pkgs, stdenv, alsaLib, atk, cairo, cups, dbus, dpkg, expat, fetchurl,
> +fontconfig, freetype, gdk_pixbuf, gnome, glib, gtk, go-ethereum, libcap,

Please take a look at the coding style guidelines at https://nixos.org/nixpkgs/manual/#chap-conventions
