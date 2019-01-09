From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 09 Jan 2019 20:59:20 +0000
Message-ID: <53599.rc246541869@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc246382416@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc246382416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r246541869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  pname = "pylev";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {

I think I forgot to instruct that for `pylev` and `pastel` there should be a comment like `No tests in PyPi Tarball`.
