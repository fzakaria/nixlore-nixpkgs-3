From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rund: init at version 1.0.0
Date: Sat, 06 Apr 2019 04:35:11 +0000
Message-ID: <59047.rc272783624@nixpkgs.nixlore.dev>
In-Reply-To: <59047.patch.e718f2ebefe6@nixpkgs.nixlore.dev>
References: <59047@nixpkgs.nixlore.dev> <59047.patch.e718f2ebefe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59047#discussion_r272783624
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rund/default.nix b/pkgs/development/tools/rund/default.nix
> @@ -0,0 +1,47 @@
> +{stdenv, lib, fetchFromGitHub, which, dcompiler ? (import <nixpkgs> {}).ldc }:
> +
> +stdenv.mkDerivation rec {
> +  name = "rund-${version}";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {

extra indentation, should be 2 spaces
