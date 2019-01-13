From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: cssutils -> css-parser
Date: Sun, 13 Jan 2019 12:16:06 +0000
Message-ID: <53865.rc247344250@nixpkgs.nixlore.dev>
In-Reply-To: <53865.patch.d88fd61a4215@nixpkgs.nixlore.dev>
References: <53865@nixpkgs.nixlore.dev> <53865.patch.d88fd61a4215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53865#discussion_r247344250
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/css-parser/default.nix b/pkgs/development/python-modules/css-parser/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi, mock }:

```suggestion
{ lib, buildPythonPackage, fetchPypi }:
```
