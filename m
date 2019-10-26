From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trojita: PGP decryption support
Date: Sat, 26 Oct 2019 12:16:45 +0000
Message-ID: <67932.rc339298024@nixpkgs.nixlore.dev>
In-Reply-To: <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
References: <67932@nixpkgs.nixlore.dev> <67932.patch.6d03ad2fec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67932#discussion_r339298024
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kf5gpgmepp/default.nix b/pkgs/development/libraries/kf5gpgmepp/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchgit, cmake, extra-cmake-modules, qtbase, boost, gpgme }:

```suggestion
{ stdenv, fetchgit, cmake, extra-cmake-modules, qtbase, boost, gpgme }:
```
