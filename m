From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shab: init at 1.0.0
Date: Fri, 22 Feb 2019 11:10:08 +0000
Message-ID: <56164.rc259300651@nixpkgs.nixlore.dev>
In-Reply-To: <56164.rc259247255@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev> <56164.rc259247255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164#discussion_r259300651
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shab/shab.nix b/pkgs/tools/text/shab/shab.nix
> @@ -0,0 +1,66 @@
> +{ bash, stdenv, lib, runCommand, writeText, fetchFromGitHub }:
> +let
> +  version = "1.0.0";
> +
> +  shab = stdenv.mkDerivation {

good call, fixed in 2824cd8b6f9b8e200d1187f6369fd3fe6e815ab0
