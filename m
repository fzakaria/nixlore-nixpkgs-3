From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python-modules: fix httpbin by adding all the deps
Date: Mon, 08 Jan 2018 15:44:28 +0000
Message-ID: <33615.rc160175639@nixpkgs.nixlore.dev>
In-Reply-To: <33615.patch.c88d74b2f00d@nixpkgs.nixlore.dev>
References: <33615@nixpkgs.nixlore.dev> <33615.patch.c88d74b2f00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33615#discussion_r160175639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crayons/default.nix b/pkgs/development/python-modules/crayons/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, fetchPypi, buildPythonPackage, colorama }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

drop name here and in other expressions
