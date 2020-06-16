From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.ihatemoney: 4.1 -> 4.2
Date: Tue, 16 Jun 2020 21:31:01 +0000
Message-ID: <85023.rc441153992@nixpkgs.nixlore.dev>
In-Reply-To: <85023.patch.7918f8c47acc@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev> <85023.patch.7918f8c47acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023#discussion_r441153992
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, fetchPypi, buildPythonPackage

The mix in styles (one per line vs long lines) irks me a bit here :smile:
