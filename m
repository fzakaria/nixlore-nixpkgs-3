From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 10:42:41 +0000
Message-ID: <53422.rc245474045@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245455826@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245455826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245474045
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, buildPythonPackage, pythonPackages, fetchFromGitHub, snappy, cffi }:
> +
> +buildPythonPackage rec {
> +  name = "python-snappy";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {

Good point. No particular reason other than than I did not know whether I needed a later version when I started. Changed.
