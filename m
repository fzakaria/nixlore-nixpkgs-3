From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-sql-explorer: init at 1.1.2
Date: Thu, 07 Feb 2019 00:02:36 +0000
Message-ID: <55029.rc254502548@nixpkgs.nixlore.dev>
In-Reply-To: <55029.patch.20eff883b197@nixpkgs.nixlore.dev>
References: <55029@nixpkgs.nixlore.dev> <55029.patch.20eff883b197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55029#discussion_r254502548
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sql-explorer/default.nix b/pkgs/development/python-modules/django-sql-explorer/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi

```suggestion
{ stdenv, lib, buildPythonPackage, fetchPypi
```
