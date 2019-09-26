From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Thu, 26 Sep 2019 13:35:54 +0000
Message-ID: <67932.rc328616279@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r328616279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kf5gpgmepp/default.nix b/pkgs/development/libraries/kf5gpgmepp/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchgit, cmake, kdeFrameworks, qt5, boost, gpgme }:

qt5 should then go as well (and kdeFrameworks). Then add qtbase and extra-cmake-modules.
