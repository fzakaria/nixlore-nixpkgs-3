From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bumpversion: init at 0.5.3
Date: Fri, 08 Feb 2019 03:52:21 +0000
Message-ID: <55034.rc254949209@nixpkgs.nixlore.dev>
In-Reply-To: <55034.rc253261385@nixpkgs.nixlore.dev>
References: <55034@nixpkgs.nixlore.dev> <55034.rc253261385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55034#discussion_r254949209
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bumpversion/default.nix b/pkgs/development/python-modules/bumpversion/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub }:
> +
> +buildPythonPackage rec {

its in devDependencies for the project i try to package up.. but i guess it can be used as a application
