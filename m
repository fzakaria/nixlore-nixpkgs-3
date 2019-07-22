From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Mon, 22 Jul 2019 08:29:29 +0000
Message-ID: <65234.rc305727104@nixpkgs.nixlore.dev>
In-Reply-To: <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev> <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#discussion_r305727104
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, glibcLocales, pytestrunner, setuptools_scm
> +, mpmath, isort, strategies

```suggestion
, mpmath, isort, strategies, pythonOlder
```
