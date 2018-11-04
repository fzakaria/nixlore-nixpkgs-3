From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-gitlab: init at 1.6.0
Date: Sun, 04 Nov 2018 14:24:33 +0000
Message-ID: <49744.rc230590775@nixpkgs.nixlore.dev>
In-Reply-To: <49744.rc230590118@nixpkgs.nixlore.dev>
References: <49744@nixpkgs.nixlore.dev> <49744.rc230590118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49744#discussion_r230590775
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httmock/default.nix b/pkgs/development/python-modules/httmock/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub, requests }:
> +
> +buildPythonPackage rec {
> +  pname   = "httmock";
> +  version = "1.2.6";
> +
> +  src = fetchFromGitHub {

yes
