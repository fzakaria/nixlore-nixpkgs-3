From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Fri, 15 May 2020 17:11:05 +0000
Message-ID: <87865.rc425937407@nixpkgs.nixlore.dev>
In-Reply-To: <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
References: <87865@nixpkgs.nixlore.dev> <87865.patch.14f015a15cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865#discussion_r425937407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -1,8 +1,31 @@
> -{ stdenv, python3Packages, fetchFromGitHub, fetchpatch, rustPlatform, pkgconfig, openssl, CoreServices, Security }:
> +{ stdenv
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchpatch

```suggestion
, fetchpatch
, isPy27
```
