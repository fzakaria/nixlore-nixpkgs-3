From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mbed-ls: init at 1.6.2
Date: Mon, 14 Jan 2019 16:15:17 +0000
Message-ID: <53956.rc247555642@nixpkgs.nixlore.dev>
In-Reply-To: <53956.patch.a2c59930f355@nixpkgs.nixlore.dev>
References: <53956@nixpkgs.nixlore.dev> <53956.patch.a2c59930f355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53956#discussion_r247555642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mbed-ls/default.nix b/pkgs/development/python-modules/mbed-ls/default.nix
> @@ -0,0 +1,26 @@
> +{ lib , buildPythonPackage , fetchPypi, appdirs, fasteners, prettytable }:

```suggestion
{ lib, buildPythonPackage, fetchPypi, appdirs, fasteners, prettytable }:
```
