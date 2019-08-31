From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grpcio-tools: fix undefined symbol error on armv6l
Date: Sat, 31 Aug 2019 09:55:05 +0000
Message-ID: <67808.rc319718414@nixpkgs.nixlore.dev>
In-Reply-To: <67808.patch.71d3874967bb@nixpkgs.nixlore.dev>
References: <67808@nixpkgs.nixlore.dev> <67808.patch.71d3874967bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67808#discussion_r319718414
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, buildPythonPackage, fetchPypi, protobuf, grpcio }:
> +{ stdenv, lib, buildPythonPackage, fetchPypi, protobuf, grpcio }:

this is an unnecessary change, please don't do that.
