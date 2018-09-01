From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Sat, 01 Sep 2018 12:40:14 +0000
Message-ID: <44978.rc214512798@nixpkgs.nixlore.dev>
In-Reply-To: <44978.patch.9f3707d83aad@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev> <44978.patch.9f3707d83aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#discussion_r214512798
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-download/default.nix b/pkgs/tools/package-management/cargo-download/default.nix
> @@ -0,0 +1,5 @@
> +{ lib, buildPlatform, buildRustCrate, fetchgit }:
> +
> +((import ./Cargo.nix { inherit lib buildPlatform buildRustCrate fetchgit; }).cargo_download {}).override {
> +
> +}

Why the empty override?
