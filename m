From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asio: add old version 1.10.8
Date: Mon, 11 Jun 2018 16:40:52 +0000
Message-ID: <41822.rc194469490@nixpkgs.nixlore.dev>
In-Reply-To: <41822.rc194462580@nixpkgs.nixlore.dev>
References: <41822@nixpkgs.nixlore.dev> <41822.rc194462580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41822#discussion_r194469490
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/asio/generic.nix b/pkgs/development/libraries/asio/generic.nix
> @@ -0,0 +1,25 @@
> +{stdenv, fetchurl, boost, openssl
> +, version, sha256, ...

Not work without triple dots
```
nix build -f /home/test/src_nix/nixpkgs_my asio_1_10                                                                                                                     
error: anonymous function at /home/test/src_nix/nixpkgs_my/pkgs/development/libraries/asio/generic.nix:1:1 called with unexpected argument 'callPackage', at /home/test/src_nix/nixpkgs_my/lib/customisation.nix:74:12
```
