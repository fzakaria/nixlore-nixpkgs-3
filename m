From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kconfiglib: init at 10.36.0
Date: Fri, 25 Jan 2019 06:01:23 +0000
Message-ID: <54537.rc250874868@nixpkgs.nixlore.dev>
In-Reply-To: <54537.rc250624197@nixpkgs.nixlore.dev>
References: <54537@nixpkgs.nixlore.dev> <54537.rc250624197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54537#discussion_r250874868
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Kconfiglib/default.nix b/pkgs/development/python-modules/Kconfiglib/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub }:
> +buildPythonPackage rec {
> +  pname = "Kconfiglib";

yet the correct name is `Kconfiglib` :p but well I changed it
