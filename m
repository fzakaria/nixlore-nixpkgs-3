From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strawberry: init at 0.6.3
Date: Wed, 28 Aug 2019 08:43:38 +0000
Message-ID: <67605.rc318461119@nixpkgs.nixlore.dev>
In-Reply-To: <67605.patch.5a12e12b49c3@nixpkgs.nixlore.dev>
References: <67605@nixpkgs.nixlore.dev> <67605.patch.5a12e12b49c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67605#discussion_r318461119
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -0,0 +1,45 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub, cmake, pkgconfig
> +, alsaLib, boost, chromaprint, fftw, gnutls, libcdio, libmtp, libpthreadstubs, libtasn1, libXdmcp, pcre, protobuf, sqlite, taglib

This line is quite long, could it be split into two?
