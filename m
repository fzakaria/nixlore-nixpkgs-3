From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.itanium_demangler: init at 1.0
Date: Tue, 10 Sep 2019 17:32:01 +0000
Message-ID: <68425.rc322871685@nixpkgs.nixlore.dev>
In-Reply-To: <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
References: <68425@nixpkgs.nixlore.dev> <68425.patch.3d61319e3f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68425#discussion_r322871685
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itanium_demangler/default.nix b/pkgs/development/python-modules/itanium_demangler/default.nix
> @@ -0,0 +1,21 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, pkgs

```suggestion
, lib
```
