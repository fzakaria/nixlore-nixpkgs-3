From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Thu, 05 Mar 2020 13:33:55 +0000
Message-ID: <68702.rc388294608@nixpkgs.nixlore.dev>
In-Reply-To: <68702.rc333258482@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev> <68702.rc333258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r388294608
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

@edolstra now that Nix also uses some rust, do you have some new insights in how you would like to see these kind of things one in a reproducible manner?
