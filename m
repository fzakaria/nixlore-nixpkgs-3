From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qimgv: enable video support
Date: Sat, 11 Apr 2020 23:55:17 +0000
Message-ID: <84965.rc407124570@nixpkgs.nixlore.dev>
In-Reply-To: <84965.patch.a276d1220d80@nixpkgs.nixlore.dev>
References: <84965@nixpkgs.nixlore.dev> <84965.patch.a276d1220d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84965#discussion_r407124570
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qimgv/default.nix b/pkgs/applications/graphics/qimgv/default.nix
> @@ -1,6 +1,15 @@
> [...]
> +, cmake
> +, pkgconfig
> +
> +, exiv2
> +, mpv
> +, qtbase
> +, qtimageformats
> +, qtsvg

Although I personally don't mind, and its a matter of style, but most people seem to really dislike having the item-per-line style of dependencies, so you might want to flatten them again.
