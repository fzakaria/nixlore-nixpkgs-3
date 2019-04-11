From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneer: update to 20190203
Date: Thu, 11 Apr 2019 16:16:03 +0000
Message-ID: <58682.rc274504858@nixpkgs.nixlore.dev>
In-Reply-To: <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
References: <58682@nixpkgs.nixlore.dev> <58682.patch.9e2a22ae8739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58682#discussion_r274504858
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
> @@ -1,29 +1,30 @@
> -{ fetchFromGitHub, stdenv, autoconf, automake, pkgconfig
> -, curl, libsigcxx, SDL2, SDL2_image, freetype, libvorbis, libpng, assimp, libGLU_combined
> +{ fetchFromGitHub, stdenv, cmake, pkgconfig
> +, curl, libsigcxx, SDL2, SDL2_image, freetype, libvorbis, libpng, assimp, 
> +libGLU_combined, glew

nitpick: please be consistent with the code you're adding to. In this case please move the comma to the next line:
```
, curl, libsigcxx, SDL2, SDL2_image, freetype, libvorbis, libpng, assimp
, libGLU_combined, glew
```
