From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.secp256k1: init at 0.4.0
Date: Wed, 31 Jul 2019 07:58:55 +0000
Message-ID: <65627.rc309084853@nixpkgs.nixlore.dev>
In-Reply-To: <65627.patch.cbf2525427ee@nixpkgs.nixlore.dev>
References: <65627@nixpkgs.nixlore.dev> <65627.patch.cbf2525427ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65627#discussion_r309084853
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -591,6 +591,8 @@ let
>  
>      result = callPackage ../development/ocaml-modules/ocaml-result { };
>  
> +    secp256k1 = callPackage = ../development/ocaml-modules/secp256k1 { };

oops, sorry about that
