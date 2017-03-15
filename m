From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 11:11:23 +0000
Message-ID: <23914.rc106139393@nixpkgs.nixlore.dev>
In-Reply-To: <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.patch.d3282b1b8ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106139393
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github/cligh/default.nix b/pkgs/development/tools/github/cligh/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, pythonPackages }:
> +
> +with pythonPackages;
> +buildPythonPackage rec {

I would use buildPythonApplication here.
