From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-dedupe: add new package at the latest git revision.
Date: Sat, 18 Feb 2017 17:46:00 +0000
Message-ID: <22938.rc101898137@nixpkgs.nixlore.dev>
In-Reply-To: <22938.patch.448cbb36723f@nixpkgs.nixlore.dev>
References: <22938@nixpkgs.nixlore.dev> <22938.patch.448cbb36723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22938#discussion_r101898137
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-dedupe/default.nix b/pkgs/tools/filesystems/btrfs-dedupe/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchgit, rustPlatform, lzo, zlib }:
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "btrfs-dedupe-${version}";
> +  version = "1.0.3-git";

Why not `1.1.0`?
