From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Sat, 19 Oct 2019 18:04:27 +0000
Message-ID: <68702.rc336747578@nixpkgs.nixlore.dev>
In-Reply-To: <68702.rc333258482@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev> <68702.rc333258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r336747578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

There is carnix, which has different problems.
