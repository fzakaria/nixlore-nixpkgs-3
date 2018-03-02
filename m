From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Py junos eznc
Date: Fri, 02 Mar 2018 20:03:17 +0000
Message-ID: <36215.rc171949657@nixpkgs.nixlore.dev>
In-Reply-To: <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
References: <36215@nixpkgs.nixlore.dev> <36215.patch.1689c3c53f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36215#discussion_r171949657
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scp/default.nix b/pkgs/development/python-modules/scp/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +, pythonPackages
> +, setuptools

not used
