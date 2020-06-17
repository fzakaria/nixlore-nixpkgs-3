From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Wed, 17 Jun 2020 17:21:53 +0000
Message-ID: <85023.rc441705710@nixpkgs.nixlore.dev>
In-Reply-To: <85023.rc441153992@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.rc441153992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441705710
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchPypi, buildPythonPackage

I ran nixpkgs-fmt on the file :)
