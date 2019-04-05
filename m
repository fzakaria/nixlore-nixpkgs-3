From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: init at 0.8.1
Date: Fri, 05 Apr 2019 06:25:27 +0000
Message-ID: <58644.rc272456951@nixpkgs.nixlore.dev>
In-Reply-To: <58644.rc272449688@nixpkgs.nixlore.dev>
References: <58644@nixpkgs.nixlore.dev> <58644.rc272449688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58644#discussion_r272456951
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgconfig, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "wasm-pack-${version}";
> +  version = "v0.8.0";

Hi @tadeokondrak, thanks for reviewing this.

I've made the suggested change. Will push the change once I'm doing building and testing.
