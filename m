From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Wed, 19 Apr 2017 20:55:33 +0000
Message-ID: <25021.rc112311498@nixpkgs.nixlore.dev>
In-Reply-To: <25021.rc112234854@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.rc112234854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112311498
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, pythonPackages, fetchurl, openssl, makeWrapper }:

@FRidh: my 'problem' was that the package is both: a Python dkim library by origin, but a set of very useful tools with man pages and all as well. I could move this to development/python-modules, so other Python applications can easily use it? While retaining the fact that it *also* installs some useful executables.
