From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strawberry: init at 0.6.3
Date: Wed, 28 Aug 2019 09:09:54 +0000
Message-ID: <67605.rc318473130@nixpkgs.nixlore.dev>
In-Reply-To: <67605.rc318461328@nixpkgs.nixlore.dev>
References: <67605@nixpkgs.nixlore.dev> <67605.rc318461328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67605#discussion_r318473130
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -0,0 +1,45 @@
> +{ mkDerivation, stdenv, lib, fetchFromGitHub, cmake, pkgconfig

See https://github.com/NixOS/nixpkgs/issues/65399.

stdenv is used in ```stdenv.isLinux```.
