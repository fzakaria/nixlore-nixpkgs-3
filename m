From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 20 Oct 2020 12:01:59 +0000
Message-ID: <85810.rc508441990@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r512629384@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r512629384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r508441990
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,32 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, isPy27
> +, lib

```suggestion
{ lib,
, buildPythonPackage
, fetchPypi
, isPy27
```
