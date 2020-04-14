From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Tue, 14 Apr 2020 15:01:10 +0000
Message-ID: <85142.rc408207569@nixpkgs.nixlore.dev>
In-Reply-To: <85142@nixpkgs.nixlore.dev>
References: <85142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142#discussion_r408207569
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-crypto/pk.nix b/pkgs/development/ocaml-modules/mirage-crypto/pk.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, buildDunePackage, ounit, randomconv, mirage-crypto, mirage-crypto-rng

The `stdenv` parameter is not used.
