From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shab: init at 1.0.0
Date: Fri, 22 Feb 2019 08:20:12 +0000
Message-ID: <56164.rc259247255@nixpkgs.nixlore.dev>
In-Reply-To: <56164@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164#discussion_r259247255
X-GitHub-Login: markuskowa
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

A `meta` attribute would be nice.
