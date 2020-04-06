From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb: 4.0.12 -> 4.2.5
Date: Mon, 06 Apr 2020 05:08:07 +0000
Message-ID: <84320.rc403832219@nixpkgs.nixlore.dev>
In-Reply-To: <84320.rc403669892@nixpkgs.nixlore.dev>
References: <84320@nixpkgs.nixlore.dev> <84320.rc403669892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84320#discussion_r403832219
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchurl }:
> +
> +buildPythonPackage rec {
> +  pname = "cheetah3";
> +  version = "3.2.4";
> +
> +  src = fetchurl {

I can't seem to get the package via fetchPypi. Not sure as to what is the reason for that. fetchPypi tries the domains `files.pythonhosted.org` and `pypi.io` and fails with both.
