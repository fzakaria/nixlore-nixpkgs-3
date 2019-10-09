From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Wed, 09 Oct 2019 22:27:23 +0000
Message-ID: <68702.rc333260365@nixpkgs.nixlore.dev>
In-Reply-To: <68702.rc333258482@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev> <68702.rc333258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r333260365
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

Is there some kind of   cargo2nix tool I can use instead?
