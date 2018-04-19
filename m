From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Thu, 19 Apr 2018 05:04:44 +0000
Message-ID: <39117.rc182634109@nixpkgs.nixlore.dev>
In-Reply-To: <39117.rc182605335@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.rc182605335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r182634109
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -37,15 +37,13 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake python2 pkgconfig yasm autoconf automake libtool m4

Are you sure autoconf and automake are still needed with cmake/ninja?
