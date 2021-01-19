From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterburn: init at 4.6.0
Date: Tue, 19 Jan 2021 20:20:00 +0000
Message-ID: <68680.rc560466863@nixpkgs.nixlore.dev>
In-Reply-To: <68680.rc559260085@nixpkgs.nixlore.dev>
References: <68680@nixpkgs.nixlore.dev> <68680.rc559260085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68680#discussion_r560466863
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

addressed.
