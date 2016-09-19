From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.7_rev63a4c23 -> 2.7_revc8e1aec
Date: Mon, 19 Sep 2016 15:17:04 +0000
Message-ID: <18758.rc79415018@nixpkgs.nixlore.dev>
In-Reply-To: <18758.patch.dccb882e4578@nixpkgs.nixlore.dev>
References: <18758@nixpkgs.nixlore.dev> <18758.patch.dccb882e4578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18758#discussion_r79415018
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
> @@ -2,13 +2,13 @@
>  , xcbutilimage, pam, libX11, libev, cairo, libxkbcommon, libxkbfile }:
>  
>  stdenv.mkDerivation rec {
> -  rev = "63a4c23ec6f0b3f62144122a4277d51caf023e4f";
> +  rev = "c8e1aece7301c3c6481bf2f695734f8d273f252e";
>    name = "i3lock-color-2.7_rev${builtins.substring 0 7 rev}";
>    src = fetchFromGitHub {
>      owner = "Arcaena";

Was this transferred to `chrjguill`?
