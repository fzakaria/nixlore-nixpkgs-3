From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sat, 03 Feb 2018 08:46:54 +0000
Message-ID: <32760.rc165809087@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.de3e85a7abf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r165809087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
> @@ -0,0 +1,19 @@
> +{ buildPythonPackage , fetchPypi , python , stdenv }:
> +
> +buildPythonPackage rec {

Tests are not run. I noticed no tests are included in this archive.
