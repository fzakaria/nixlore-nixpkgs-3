From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages_latest.phylogenetics: init at unstable-2019-11-15
Date: Mon, 02 Dec 2019 22:34:59 +0000
Message-ID: <74837.rc352895797@nixpkgs.nixlore.dev>
In-Reply-To: <74837.patch.6b8de994a102@nixpkgs.nixlore.dev>
References: <74837@nixpkgs.nixlore.dev> <74837.patch.6b8de994a102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74837#discussion_r352895797
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cfstream/default.nix b/pkgs/development/ocaml-modules/cfstream/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, buildDunePackage, fetchFromGitHub, m4, core_kernel, ounit }:
> +
> +buildDunePackage rec {
> +  pname = "cfstream";
> +  version = "1.3.0";
> +
> +  minimumSupportedOcamlVersion = "4.04.1";

`minimumOCamlVersion` (see: https://nixos.org/nixpkgs/manual/#sec-language-ocaml)
