From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 16:19:28 +0000
Message-ID: <34761.rc167274577@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.e6a42f825264@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.e6a42f825264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167274577
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/habanero/default.nix b/pkgs/development/python-modules/habanero/default.nix
> @@ -0,0 +1,25 @@
> +{ buildPythonPackage, lib, fetchFromGitHub
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  name = "habanero-${version}";

`pname`
