From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages_latest.phylogenetics: init at unstable-2019-11-15
Date: Wed, 04 Dec 2019 17:41:26 +0000
Message-ID: <74837.rc353887765@nixpkgs.nixlore.dev>
In-Reply-To: <74837.patch.eddfe95f2935@nixpkgs.nixlore.dev>
References: <74837@nixpkgs.nixlore.dev> <74837.patch.eddfe95f2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74837#discussion_r353887765
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/biocaml/default.nix b/pkgs/development/ocaml-modules/biocaml/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, buildDunePackage, fetchFromGitHub
> +, ounit, async, base64, camlzip, cfstream
> +, core, ppx_jane, ppx_sexp_conv, rresult, uri, xmlm }:
> +
> +buildDunePackage rec {
> +  pname = "biocaml";
> +  version = "0.10.0";
> +

```suggestion

  minimumOCamlVersion = "4.07";
  
```
