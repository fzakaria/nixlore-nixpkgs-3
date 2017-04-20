From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Thu, 20 Apr 2017 18:24:46 +0000
Message-ID: <25021.rc112526578@nixpkgs.nixlore.dev>
In-Reply-To: <25021.rc112234854@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.rc112234854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112526578
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, pythonPackages, fetchurl, openssl, makeWrapper }:

@Mic92, @FRidh: I think this is what you both intended? 
- code in development/python-modules/dkimpy
- callPackage in pythonPackages
- alias in all-packages
