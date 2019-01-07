From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:14:33 +0000
Message-ID: <53599.rc245830600@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.8aa6c116f21c@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.8aa6c116f21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245830600
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi,
> +  isPy27, isPy34,
> +  pylev, pastel, typing, enum34 }:
> +buildPythonPackage rec {
> +  pname = "clikit";
> +  version = "0.2.3";
> +
> +  src = fetchPypi {

I'm also not seeing any tests in this tarball also. So checks should be disabled.
