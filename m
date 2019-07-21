From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.cherrypy: fix build
Date: Sun, 21 Jul 2019 17:40:31 +0000
Message-ID: <65217.rc305628467@nixpkgs.nixlore.dev>
In-Reply-To: <65217.rc305627520@nixpkgs.nixlore.dev>
References: <65217@nixpkgs.nixlore.dev> <65217.rc305627520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65217#discussion_r305628467
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-scm-git-archive/default.nix b/pkgs/development/python-modules/setuptools-scm-git-archive/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildPythonPackage, fetchPypi, setuptools_scm, pytest }:
> +
> +buildPythonPackage rec {
> +  pname = "setuptools_scm_git_archive";

I've updated the pname to the pypi name, and updated fetchPypi accordingly
