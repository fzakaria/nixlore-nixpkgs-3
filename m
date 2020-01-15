From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yoda: provide python3Packages.yoda
Date: Wed, 15 Jan 2020 08:10:34 +0000
Message-ID: <77642.rc366738567@nixpkgs.nixlore.dev>
In-Reply-To: <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
References: <77642@nixpkgs.nixlore.dev> <77642.patch.db4210c6be10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77642#discussion_r366738567
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchurl, python2Packages, root, makeWrapper, zlib, withRootSupport ? false }:
> +{ stdenv, fetchurl, fetchpatch, pythonPackages, root, makeWrapper, zlib, withRootSupport ? false }:

```suggestion
{ stdenv, fetchurl, fetchpatch, python, root, makeWrapper, zlib, withRootSupport ? false }:
```
