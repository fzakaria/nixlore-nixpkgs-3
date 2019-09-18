From: "vyorkin" <vyorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Wed, 18 Sep 2019 06:30:31 +0000
Message-ID: <68962.rc325501479@nixpkgs.nixlore.dev>
In-Reply-To: <68962.rc325250418@nixpkgs.nixlore.dev>
References: <68962@nixpkgs.nixlore.dev> <68962.rc325250418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962#discussion_r325501479
X-GitHub-Login: vyorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/protoc/default.nix b/pkgs/development/ocaml-modules/protoc/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, buildOcaml, ppx_deriving_protobuf }:
> +
> +buildOcaml rec {

I've seen that some packages use [buildOcaml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/default.nix), for example [textutils](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/textutils/default.nix). Not sure I understand when to use what... (I'll learn eventually :smile:)
