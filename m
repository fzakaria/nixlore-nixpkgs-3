From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 01:19:40 +0000
Message-ID: <73372.rc346085994@nixpkgs.nixlore.dev>
In-Reply-To: <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev> <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372#discussion_r346085994
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, buildPythonPackage, fetchPypi, pkgs }:

please import libxml directly
```suggestion
{ lib, buildPythonPackage, fetchPypi, libxml2 }:
```
