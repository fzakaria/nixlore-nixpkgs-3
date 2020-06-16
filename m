From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Tue, 16 Jun 2020 21:50:57 +0000
Message-ID: <85023.rc441162623@nixpkgs.nixlore.dev>
In-Reply-To: <85023.rc441153992@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.rc441153992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441162623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchPypi, buildPythonPackage

I think I started doing this, everything but python packages are included in the first line, python packages are then entered 1 per line.

Generally `stdenv, lib, fetchPypi, buildPythonPackage` are unlikely to ever change, so just have them together.

I guess it's just a personal preference
