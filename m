From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifconfig-parser and jc: init
Date: Tue, 18 Feb 2020 16:25:08 +0000
Message-ID: <79452.rc380784407@nixpkgs.nixlore.dev>
In-Reply-To: <79452.rc379640170@nixpkgs.nixlore.dev>
References: <79452@nixpkgs.nixlore.dev> <79452.rc379640170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79452#discussion_r380784407
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, buildPythonPackage, fetchPypi,
> +  ruamel_yaml, ifconfig-parser, xmltodict }:
> +
> +buildPythonPackage rec {
> +  pname = "jc";
> +  version = "1.7.2";

TIL, thank you!
