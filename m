From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simpleldap: remove
Date: Thu, 19 Jul 2018 07:37:07 +0000
Message-ID: <43782.rc203627692@nixpkgs.nixlore.dev>
In-Reply-To: <43782@nixpkgs.nixlore.dev>
References: <43782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43782#discussion_r203627692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpleldap/default.nix b/pkgs/development/python-modules/simpleldap/default.nix
> @@ -0,0 +1,31 @@
> +{ buildPythonPackage, ldap, pep8, pytest, tox, lib, fetchFromGitHub, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "simpleldap";
> +  version = "0.8";
> +
> +  src = fetchFromGitHub {

What's the reason you switched to `fetchFromGitHub`? Please add an inline comment.
