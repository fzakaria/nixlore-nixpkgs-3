From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Wed, 04 Mar 2020 06:20:08 +0000
Message-ID: <68702.rc387468081@nixpkgs.nixlore.dev>
In-Reply-To: <68702.rc333258482@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev> <68702.rc333258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r387468081
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

TenX has a cargo2nix tool https://github.com/tenx-tech/cargo2nix
