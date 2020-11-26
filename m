From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netgen-mesher: init at version 6.2.2004
Date: Thu, 26 Nov 2020 18:03:28 +0000
Message-ID: <73932.rc531174480@nixpkgs.nixlore.dev>
In-Reply-To: <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev> <73932.patch.bcf876e73924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932#discussion_r531174480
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
> +  pname = "netgen-mesher";
> +
> +  version = "6.2.2004";

```suggestion

stdenv.mkDerivation rec {
  pname = "netgen-mesher";
  version = "6.2.2004";
```
