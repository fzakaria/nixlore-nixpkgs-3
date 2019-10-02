From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] testdisk: deduplicating testdisk/photorec
Date: Wed, 02 Oct 2019 14:39:53 +0000
Message-ID: <69945.rc330589193@nixpkgs.nixlore.dev>
In-Reply-To: <69945.rc330530785@nixpkgs.nixlore.dev>
References: <69945@nixpkgs.nixlore.dev> <69945.rc330530785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69945#discussion_r330589193
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -0,0 +1,71 @@
> +{ mkDerivation
> +, stdenv
> +, fetchurl
> +, ncurses
> +, libuuid
> +, pkgconfig
> +, enableJpeg ? false, libjpeg ? null

Yeah, they could. For some reason I was on some explicit train at that point. I will flip at least libjpeg.
