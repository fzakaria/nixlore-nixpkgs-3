From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-xbuild: 0.5.12 -> 0.5.13
Date: Thu, 11 Jul 2019 07:54:19 +0000
Message-ID: <64531.rc302407920@nixpkgs.nixlore.dev>
In-Reply-To: <64531.patch.0d9b874d11cc@nixpkgs.nixlore.dev>
References: <64531@nixpkgs.nixlore.dev> <64531.patch.0d9b874d11cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64531#discussion_r302407920
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-xbuild/default.nix b/pkgs/development/tools/rust/cargo-xbuild/default.nix
> @@ -1,19 +1,19 @@
> -{ stdenv, fetchFromGitHub, rustPlatform }:
> +{ lib, fetchFromGitHub, rustPlatform }:

Please don't make these unnecessary changes.
