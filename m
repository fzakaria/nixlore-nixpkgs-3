From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 04 Nov 2019 02:19:47 +0000
Message-ID: <67423.rc341890166@nixpkgs.nixlore.dev>
In-Reply-To: <67423.patch.890dee6e152a@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev> <67423.patch.890dee6e152a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#discussion_r341890166
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema3/default.nix b/pkgs/development/python-modules/jsonschema3/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, buildPythonPackage, fetchPypi, python

This file is no longer needed as jsonschema has been updated to 3.1 already
