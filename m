From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Dependencies for realms-wiki
Date: Wed, 18 Jan 2017 17:31:41 +0000
Message-ID: <21873.rc96690209@nixpkgs.nixlore.dev>
In-Reply-To: <21873.rc96140499@nixpkgs.nixlore.dev>
References: <21873@nixpkgs.nixlore.dev> <21873.rc96140499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21873#discussion_r96690209
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich.nix b/pkgs/development/python-modules/dulwich.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildPythonPackage, fetchurl
> +, pkgs, gevent, geventhttpclient, mock, fastimport }:

the reasoning behind passing individual packages is to make it easier to overwrite them?
