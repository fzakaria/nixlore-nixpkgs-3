From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add TLAPS and TLA+ Toolbox
Date: Tue, 10 Apr 2018 08:26:37 +0000
Message-ID: <38589.rc180334330@nixpkgs.nixlore.dev>
In-Reply-To: <38589.patch.d14a4760541d@nixpkgs.nixlore.dev>
References: <38589@nixpkgs.nixlore.dev> <38589.patch.d14a4760541d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38589#discussion_r180334330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/tlaps.nix b/pkgs/applications/science/logic/tlaplus/tlaps.nix
> @@ -0,0 +1,56 @@
> +{ lib
> +, fetchurl
> +, makeWrapper
> +, stdenv
> +, ocaml, gawk, isabelle, cvc3, perl, wget, which
> +, ...

`...` should be removed.
