From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_protobuf: init at 2.7
Date: Mon, 09 Sep 2019 14:20:27 +0000
Message-ID: <68304.rc322269184@nixpkgs.nixlore.dev>
In-Reply-To: <68304.patch.07f030790169@nixpkgs.nixlore.dev>
References: <68304@nixpkgs.nixlore.dev> <68304.patch.07f030790169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68304#discussion_r322269184
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -694,6 +694,8 @@ let
>  
>      ppx_deriving_yojson = callPackage ../development/ocaml-modules/ppx_deriving_yojson {};
>  
> +    ppx_deriving_protobuf = callPackage ../development/ocaml-modules/ppx_deriving_protobuf {};

Please try to keep this list locally sorted in alphabetical order.
