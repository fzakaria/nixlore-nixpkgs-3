From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen-mesher: init at version 6.2.2004
Date: Tue, 09 Feb 2021 00:25:52 +0000
Message-ID: <73932.rc572473754@nixpkgs.nixlore.dev>
In-Reply-To: <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev> <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932#discussion_r572473754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/geometry/netgen-mesher/default.nix b/pkgs/applications/science/geometry/netgen-mesher/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, opencascade, fetchFromGitHub, cmake, python3, tcl, tk, libjpeg, zlib, mesa, libGLU, xorg, ffmpeg }:
> +
> +
> +stdenv.mkDerivation rec {

```suggestion
{ stdenv, opencascade, fetchFromGitHub, cmake, python3, tcl, tk, libjpeg, zlib, mesa, libGLU, xorg, ffmpeg }:

stdenv.mkDerivation rec {
```
