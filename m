From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mlgmpidl: 1.2.6 -> 1.2.7
Date: Sat, 15 Sep 2018 11:10:21 +0000
Message-ID: <46640.rc217882624@nixpkgs.nixlore.dev>
In-Reply-To: <46640.rc217882497@nixpkgs.nixlore.dev>
References: <46640@nixpkgs.nixlore.dev> <46640.rc217882497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46640#discussion_r217882624
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mlgmpidl/default.nix b/pkgs/development/ocaml-modules/mlgmpidl/default.nix
> @@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
>      license = stdenv.lib.licenses.lgpl21;
>      inherit (ocaml.meta) platforms;
>      maintainers = [ stdenv.lib.maintainers.vbgl ];
> +    broken = stdenv.isAarch64;

You are right. Sorry.
