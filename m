From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sun, 22 Jan 2017 05:07:44 +0000
Message-ID: <21734.rc97213268@nixpkgs.nixlore.dev>
In-Reply-To: <21734.rc97206444@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev> <21734.rc97206444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#discussion_r97213268
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-update-source/default.nix b/pkgs/tools/package-management/nix-update-source/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs, fetchurl, python3Packages, nix-prefetch-scripts }:
> +python3Packages.buildPythonApplication rec {
> +  version = "0.2.1";
> +  name = "nix-update-source-${version}";
> +  src = fetchurl {

Good point - done.
