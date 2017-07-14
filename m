From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zc_lockfile: 1.0.2 -> 1.2.1
Date: Fri, 14 Jul 2017 07:45:23 +0000
Message-ID: <27371.rc127402752@nixpkgs.nixlore.dev>
In-Reply-To: <27371.patch.66cb8f484ff3@nixpkgs.nixlore.dev>
References: <27371@nixpkgs.nixlore.dev> <27371.patch.66cb8f484ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27371#discussion_r127402752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zc_lockfile/default.nix b/pkgs/development/python-modules/zc_lockfile/default.nix
> @@ -0,0 +1,18 @@
> +{ buildPythonPackage, pkgs, stdenv }:

just pass in `fetchurl` (or `fetchPypi`!) and not `pkgs`)
