From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dkimpy: init -> 0.6.1
Date: Wed, 19 Apr 2017 16:51:39 +0000
Message-ID: <25021.rc112256366@nixpkgs.nixlore.dev>
In-Reply-To: <25021.rc112234854@nixpkgs.nixlore.dev>
References: <25021@nixpkgs.nixlore.dev> <25021.rc112234854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25021#discussion_r112256366
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dkimpy/default.nix b/pkgs/tools/security/dkimpy/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, pythonPackages, fetchurl, openssl, makeWrapper }:

@bennofs pytest is only accessible via a package set like pythonPackages for python applications living outside of pythonPackages. I would say the current approach chosen here is ok and does not deviate from other python applications.
