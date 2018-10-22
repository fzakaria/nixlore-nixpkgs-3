From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sievelib: init at 1.1.1
Date: Mon, 22 Oct 2018 20:11:08 +0000
Message-ID: <48817.rc227120729@nixpkgs.nixlore.dev>
In-Reply-To: <48817.patch.a79b864b38e4@nixpkgs.nixlore.dev>
References: <48817@nixpkgs.nixlore.dev> <48817.patch.a79b864b38e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48817#discussion_r227120729
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, isPy3k, buildPythonPackage, fetchPypi, fetchpatch, mock

`isPy3k` and `stdenv` are not used in derivation. no need to have as inputs
