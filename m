From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bemenu: init at 0.1.0
Date: Wed, 01 May 2019 23:47:56 +0000
Message-ID: <60661.rc280255555@nixpkgs.nixlore.dev>
In-Reply-To: <60661.rc280252164@nixpkgs.nixlore.dev>
References: <60661@nixpkgs.nixlore.dev> <60661.rc280252164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60661#discussion_r280255555
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bemenu/default.nix b/pkgs/applications/misc/bemenu/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchFromGitHub, cairo, cmake, libxkbcommon
> +, pango, fribidi, harfbuzz, pcre, pkgconfig
> +, ncursesSupport ? true, ncurses ? null

I was thinking about this too, however is there some good way to declare x11 support since it depends on two different group of packages (`x11` and `xorg`)?

The rest I just put to maintain the same way.
