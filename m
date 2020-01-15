From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Wed, 15 Jan 2020 18:20:17 +0000
Message-ID: <77714.rc367032325@nixpkgs.nixlore.dev>
In-Reply-To: <77714.patch.22ffa0f01516@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev> <77714.patch.22ffa0f01516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#discussion_r367032325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -3,14 +3,17 @@
>  , freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
>  , pytestrunner
>  , pytest
> +, isPy3k
>  }:

```suggestion
}:

```
