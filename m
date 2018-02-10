From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 14:05:20 +0000
Message-ID: <34809.rc167399854@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.b020aef13aaf@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.b020aef13aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167399854
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack/default.nix b/pkgs/development/python-modules/msgpack/default.nix
> @@ -0,0 +1,28 @@
> +{ buildPythonPackage
> +, fetchPypi
> +, pytest
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +    pname = "msgpack";

2 space indentation
