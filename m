From: "renatoGarcia" <renatoGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.icecream: init at 2.0.0
Date: Sat, 16 May 2020 02:46:33 +0000
Message-ID: <86029.rc426110194@nixpkgs.nixlore.dev>
In-Reply-To: <86029.rc415457079@nixpkgs.nixlore.dev>
References: <86029@nixpkgs.nixlore.dev> <86029.rc415457079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86029#discussion_r426110194
X-GitHub-Login: renatoGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "executing";
> +  version = "0.4.3";
> +

The PyPI sources hasn't the test files. I'm using the GitHub release now.
