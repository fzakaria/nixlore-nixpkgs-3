From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: add native taglib dependency to taglib-ruby gem
Date: Mon, 25 Feb 2019 12:07:44 +0000
Message-ID: <56308.rc259795517@nixpkgs.nixlore.dev>
In-Reply-To: <56308.patch.c08b7460dae3@nixpkgs.nixlore.dev>
References: <56308@nixpkgs.nixlore.dev> <56308.patch.c08b7460dae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56308#discussion_r259795517
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -22,7 +22,7 @@
>  , pkgconfig , ncurses, xapian_1_2_22, gpgme, utillinux, fetchpatch, tzdata, icu, libffi
>  , cmake, libssh2, openssl, mysql, darwin, git, perl, pcre, gecode_3, curl
>  , msgpack, qt59, libsodium, snappy, libossp_uuid, lxc, libpcap, xorg, gtk2, buildRubyGem
> -, cairo, re2, rake, gobject-introspection, gdk_pixbuf, zeromq, czmq, graphicsmagick, libcxx
> +, cairo, re2, rake, gobject-introspection, gdk_pixbuf, zeromq, czmq, graphicsmagick, libcxx, taglib

Put this in the next line. This one is getting a bit long.
