From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sun, 26 Mar 2017 08:01:58 +0000
Message-ID: <24002.rc108054504@nixpkgs.nixlore.dev>
In-Reply-To: <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev> <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#discussion_r108054504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, cmake, git, pkgconfig, wget, zip
> +, makeQtWrapper, qtbase, qtx11extras
> +, libdwarf, libjpeg_turbo, libunwind, lzma, tinyxml, libX11
> +, SDL2, SDL2_gfx, SDL2_image, SDL2_ttf
> +, freeglut, mesa, mesa_glu
> +}:
> +let
> +  ver = "2016-05-13";

why not call this `version` right away?
