From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: experimental 0.17.52 -> 0.17.68
Date: Sat, 14 Sep 2019 01:26:23 +0000
Message-ID: <68704.rc324407263@nixpkgs.nixlore.dev>
In-Reply-To: <68704.patch.209733c3d6d5@nixpkgs.nixlore.dev>
References: <68704@nixpkgs.nixlore.dev> <68704.patch.209733c3d6d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68704#discussion_r324407263
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, makeWrapper
> -, alsaLib, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL
> +, alsaLib, libX11, libXcursor, libXinerama, libXrandr, libXi, libGL, libpulseaudio

If Pulseaudio is now required, then alsaLib probably will not be. Add a TODO by stable to test that theory once it catches up with 0.17.68.
