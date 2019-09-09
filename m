From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_protobuf: init at 2.7
Date: Mon, 09 Sep 2019 14:18:41 +0000
Message-ID: <68304.rc322268138@nixpkgs.nixlore.dev>
In-Reply-To: <68304.patch.07f030790169@nixpkgs.nixlore.dev>
References: <68304@nixpkgs.nixlore.dev> <68304.patch.07f030790169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68304#discussion_r322268138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_protobuf/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, buildDunePackage, cppo, ppx_tools, ppx_deriving
> +, ppxfind, opaline }:

The `opaline` argument is never used.
