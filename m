From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 3.2.4 -> 3.3.2 plus new dependencies.
Date: Mon, 21 Jan 2019 15:55:21 +0000
Message-ID: <54417.rc249501719@nixpkgs.nixlore.dev>
In-Reply-To: <54417.rc249499909@nixpkgs.nixlore.dev>
References: <54417@nixpkgs.nixlore.dev> <54417.rc249499909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54417#discussion_r249501719
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-socks/default.nix b/pkgs/development/python-modules/aiohttp-socks/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, fetchPypi, buildPythonPackage, pythonOlder, aiohttp }:
> +
> +buildPythonPackage rec {
> +  pname = "aiohttp_socks";

You will have to add `pname = "aiohttp_socks"` inside `fetchPypi`.
