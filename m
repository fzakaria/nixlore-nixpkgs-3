From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: init at 0.13.0
Date: Sat, 11 Jan 2020 21:52:47 +0000
Message-ID: <77363.rc365544006@nixpkgs.nixlore.dev>
In-Reply-To: <77363.patch.ca46ed0c02e5@nixpkgs.nixlore.dev>
References: <77363@nixpkgs.nixlore.dev> <77363.patch.ca46ed0c02e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77363#discussion_r365544006
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, rustPlatform, fetchFromGitHub, cmake, llvmPackages, openssl, pkgconfig }:

Nitpick: please use `pkg-config` (see https://github.com/NixOS/nixpkgs/pull/55094/commits/bff54052f040d57d8a3f4b43e8960497c311f04b)
