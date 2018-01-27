From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hbmqtt: init at 0.9.1
Date: Sat, 27 Jan 2018 10:22:02 +0000
Message-ID: <34322.rc164268900@nixpkgs.nixlore.dev>
In-Reply-To: <34322.rc164268822@nixpkgs.nixlore.dev>
References: <34322@nixpkgs.nixlore.dev> <34322.rc164268822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34322#discussion_r164268900
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hbmqtt/default.nix b/pkgs/development/python-modules/hbmqtt/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, fetchPypi
> +, transitions, websockets, passlib, docopt, pyyaml, nose }:
> +
> +buildPythonPackage rec {

Yes, but `websockets` is py3 only as well, so it's automatic. I'll add it anyway.
