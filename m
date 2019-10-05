From: "rencire" <rencire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argbash: init at 2.8.1
Date: Sat, 05 Oct 2019 23:25:48 +0000
Message-ID: <70489.rc331765019@nixpkgs.nixlore.dev>
In-Reply-To: <70489.rc331760571@nixpkgs.nixlore.dev>
References: <70489@nixpkgs.nixlore.dev> <70489.rc331760571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70489#discussion_r331765019
X-GitHub-Login: rencire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/argbash/default.nix b/pkgs/development/tools/misc/argbash/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, autoconf }:
> +
> +stdenv.mkDerivation rec {
> +  name = "argbash";

oops, thanks!
