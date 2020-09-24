From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: init at 3.0.0-beta14
Date: Thu, 24 Sep 2020 01:52:52 +0000
Message-ID: <69644.rc493993208@nixpkgs.nixlore.dev>
In-Reply-To: <69644.patch.db4839355241@nixpkgs.nixlore.dev>
References: <69644@nixpkgs.nixlore.dev> <69644.patch.db4839355241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69644#discussion_r493993208
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/obitools/obitools3.nix b/pkgs/applications/science/biology/obitools/obitools3.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchurl, python3Packages, cmake, python3 }:
> +
> +let
> +  pythonPackages = python3Packages;
> +in
> +
> +pythonPackages.buildPythonApplication rec {
> +  pname = "obitools3";

Is obitools3 a separate program than "obitools" https://repology.org/project/obitools/versions ?
