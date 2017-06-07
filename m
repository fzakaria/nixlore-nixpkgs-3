From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add astropy to nixpkgs.
Date: Wed, 07 Jun 2017 14:59:37 +0000
Message-ID: <26444.rc120650909@nixpkgs.nixlore.dev>
In-Reply-To: <26444.patch.15c483c4c86c@nixpkgs.nixlore.dev>
References: <26444@nixpkgs.nixlore.dev> <26444.patch.15c483c4c86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26444#discussion_r120650909
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, fetchPypi
> +, stdenv 
> +, python3Packages

don't pass in the whole package set, instead pass in individual items.
