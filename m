From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.foxdot: init at 0.8.1
Date: Thu, 22 Aug 2019 14:01:52 +0000
Message-ID: <63780.rc316694892@nixpkgs.nixlore.dev>
In-Reply-To: <63780.patch.32905843ab1f@nixpkgs.nixlore.dev>
References: <63780@nixpkgs.nixlore.dev> <63780.patch.32905843ab1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63780#discussion_r316694892
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foxdot/default.nix b/pkgs/development/python-modules/foxdot/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, buildPythonPackage, fetchPypi, tkinter, supercollider }:
> +
> +buildPythonPackage rec {
> +  pname = "FoxDot";
> +  version = "0.7.30";

``0.8.1`` is available.
