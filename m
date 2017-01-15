From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Dependencies for realms-wiki
Date: Sun, 15 Jan 2017 16:28:28 +0000
Message-ID: <21873.rc96141462@nixpkgs.nixlore.dev>
In-Reply-To: <21873.rc96140499@nixpkgs.nixlore.dev>
References: <21873@nixpkgs.nixlore.dev> <21873.rc96140499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21873#discussion_r96141462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich.nix b/pkgs/development/python-modules/dulwich.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchurl
> +, pkgs, gevent, geventhttpclient, mock, fastimport }:

How can I avoid shadowing of packages from `pkgs` by python packages with the same name in this case?
