From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: add support for waze, bluetooth tracker and IFTTT
Date: Tue, 13 Nov 2018 02:51:01 +0000
Message-ID: <50274.rc232881218@nixpkgs.nixlore.dev>
In-Reply-To: <50274.rc232717101@nixpkgs.nixlore.dev>
References: <50274@nixpkgs.nixlore.dev> <50274.rc232717101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50274#discussion_r232881218
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bt-proximity/default.nix b/pkgs/development/python-modules/bt-proximity/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub
> +, pybluez }:
> +
> +buildPythonPackage rec {
> +  pname = "bt-proximity";
> +  version = "0.0.20180217";
> +
> +  src = fetchFromGitHub {

Done
