From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 14 Apr 2020 11:05:40 +0000
Message-ID: <85169.rc408052616@nixpkgs.nixlore.dev>
In-Reply-To: <85169.rc408006715@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev> <85169.rc408006715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#discussion_r408052616
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -106,9 +114,11 @@ stdenv.mkDerivation rec {
> [...]
>      zlib
>    ] ++ stdenv.lib.optionals (!stdenv.isDarwin) [
> -    gtkspell2
> +    gdl
> +    gtkspell3
>    ] ++ stdenv.lib.optionals stdenv.isDarwin [
>      cairo
> +    gtk-mac-integration

:shrug:
