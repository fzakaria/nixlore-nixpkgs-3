From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 13:08:29 +0000
Message-ID: <34761.rc167222611@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.78ab5169641e@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.78ab5169641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167222611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis-python-rofi/default.nix b/pkgs/development/python-modules/papis-python-rofi/default.nix
> @@ -0,0 +1,20 @@
> +{ buildPythonPackage, lib, fetchFromGitHub }:
> +
> +buildPythonPackage rec {
> +  name = "papis-python-rofi-${version}";

This should be called python-rofi.
