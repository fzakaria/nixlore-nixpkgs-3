From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Sat, 21 Apr 2018 07:58:05 +0000
Message-ID: <39117.rc183203507@nixpkgs.nixlore.dev>
In-Reply-To: <39117.rc182605335@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.rc182605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r183203507
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -37,15 +37,13 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake python2 pkgconfig yasm autoconf automake libtool m4

I can't find any CMakeLists.txt file in the source distribution so you might be able to rip out cmake.
