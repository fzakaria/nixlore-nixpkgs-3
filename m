From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Sun, 02 Sep 2018 12:39:05 +0000
Message-ID: <44978.rc214539393@nixpkgs.nixlore.dev>
In-Reply-To: <44978.rc214512798@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev> <44978.rc214512798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#discussion_r214539393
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

Nevermind, I see that's what the examples in the manual are structured like...
