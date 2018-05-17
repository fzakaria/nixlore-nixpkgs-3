From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 06:43:50 +0000
Message-ID: <40606.rc188852642@nixpkgs.nixlore.dev>
In-Reply-To: <40606.patch.5a3ccf19c4cc@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev> <40606.patch.5a3ccf19c4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#discussion_r188852642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdecimal/default.nix b/pkgs/development/python-modules/cdecimal/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, python2Packages, pkgconfig }:

no `python2Packages` here as well.
