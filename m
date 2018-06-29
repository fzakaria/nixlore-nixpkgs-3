From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 0.4.0 -> 0.7.0
Date: Fri, 29 Jun 2018 16:53:09 +0000
Message-ID: <42728.rc199220329@nixpkgs.nixlore.dev>
In-Reply-To: <42728.rc199129984@nixpkgs.nixlore.dev>
References: <42728@nixpkgs.nixlore.dev> <42728.rc199129984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42728#discussion_r199220329
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fido2/default.nix b/pkgs/development/python-modules/fido2/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, six, cryptography }:
> +
> +buildPythonPackage rec {
> +  pname = "fido2";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {

The version on pypi appears to fail the test suite.
