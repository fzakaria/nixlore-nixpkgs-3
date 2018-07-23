From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.0.8 -> 0.0.10
Date: Mon, 23 Jul 2018 21:34:23 +0000
Message-ID: <44023.rc204561261@nixpkgs.nixlore.dev>
In-Reply-To: <44023.rc204556897@nixpkgs.nixlore.dev>
References: <44023@nixpkgs.nixlore.dev> <44023.rc204556897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44023#discussion_r204561261
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -33,6 +33,7 @@ in stdenv.mkDerivation {
>      ppx_deriving_yojson
>      ocamlbuild
>      ppxlib
> +    # python36Packages.python36Full # TODO

Can do, this is just for when we add the python client, `pyre`.
