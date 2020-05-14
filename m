From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: init at 0.12.4
Date: Thu, 14 May 2020 05:28:01 +0000
Message-ID: <87571.rc424878701@nixpkgs.nixlore.dev>
In-Reply-To: <87571.patch.81b7c9368c23@nixpkgs.nixlore.dev>
References: <87571@nixpkgs.nixlore.dev> <87571.patch.81b7c9368c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87571#discussion_r424878701
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix b/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, pkgconfig, rustPlatform, fetchFromGitHub, makeWrapper, openssl }:

You're not actually using `makeWrapper` or `stdenv` as far as I can see.
