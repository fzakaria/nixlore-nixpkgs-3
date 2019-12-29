From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.compiledb: init at 0.10.1 + dependencies
Date: Sun, 29 Dec 2019 19:16:18 +0000
Message-ID: <76654.rc361867366@nixpkgs.nixlore.dev>
In-Reply-To: <76654.patch.6269578030c7@nixpkgs.nixlore.dev>
References: <76654@nixpkgs.nixlore.dev> <76654.patch.6269578030c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76654#discussion_r361867366
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compiledb/default.nix b/pkgs/development/python-modules/compiledb/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pytest
> +, bashlex
> +, click
> +, shutilwhich
> +, gcc
> +, coreutils
> +}:
> +buildPythonPackage rec {

```suggestion

buildPythonPackage rec {
```
