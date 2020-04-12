From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qimgv: enable video support
Date: Sun, 12 Apr 2020 00:09:42 +0000
Message-ID: <84965.rc407125579@nixpkgs.nixlore.dev>
In-Reply-To: <84965.rc407124570@nixpkgs.nixlore.dev>
References: <84965@nixpkgs.nixlore.dev> <84965.rc407124570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84965#discussion_r407125579
X-GitHub-Login: cole-h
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

I'm firmly in the "don't really care either way" camp, but to collapse it back down means I have to disable `format-all-mode` before I save in Emacs, which is a pain since I like the other cleanup `nixpkgs-format` does for me. And, since I'm the sole maintainer, I don't imagine many others will be judging the organization (until the next PR, that is).

Thanks for the feedback, though :)
