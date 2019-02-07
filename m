From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: pythonPackages.django-jsonfield: init at 1.0.1
Date: Thu, 07 Feb 2019 00:11:25 +0000
Message-ID: <55028.rc254504318@nixpkgs.nixlore.dev>
In-Reply-To: <55028.patch.9f20cde6d8a7@nixpkgs.nixlore.dev>
References: <55028@nixpkgs.nixlore.dev> <55028.patch.9f20cde6d8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55028#discussion_r254504318
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-jsonfield/default.nix b/pkgs/development/python-modules/django-jsonfield/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, buildPythonPackage, isPyPy, fetchPypi

```suggestion
{ stdenv, lib, buildPythonPackage, fetchPypi
```
