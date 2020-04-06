From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio-{,headless}-experimental: 17.79 -> 18.26
Date: Mon, 06 Apr 2020 23:44:19 +0000
Message-ID: <84523.rc404453603@nixpkgs.nixlore.dev>
In-Reply-To: <84523.patch.cdd519c48979@nixpkgs.nixlore.dev>
References: <84523@nixpkgs.nixlore.dev> <84523.patch.cdd519c48979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84523#discussion_r404453603
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, makeWrapper
>  , alsaLib, libpulseaudio, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL
> -, factorio-utils
> +, factorio-utils, xlibs

```suggestion
, libSM, libICE, libXext, factorio-utils
```
