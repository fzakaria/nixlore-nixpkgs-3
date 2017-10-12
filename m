From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add sphinx_guzzle_theme
Date: Thu, 12 Oct 2017 06:07:58 +0000
Message-ID: <30334.rc144200953@nixpkgs.nixlore.dev>
In-Reply-To: <30334.patch.016664a80cfe@nixpkgs.nixlore.dev>
References: <30334@nixpkgs.nixlore.dev> <30334.patch.016664a80cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30334#discussion_r144200953
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, sphinx, fetchFromGitHub }:
> +
> +
> +buildPythonPackage rec {
> +  version = "0.7.11";
> +  name = "sphinx_guzzle_theme-${version}";
> +
> +  src = fetchFromGitHub {

can you use `fetchPypi` instead
