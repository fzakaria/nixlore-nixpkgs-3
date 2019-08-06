From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Tue, 06 Aug 2019 04:44:36 +0000
Message-ID: <65715.rc310879198@nixpkgs.nixlore.dev>
In-Reply-To: <65715.rc310766291@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.rc310766291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r310879198
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tcslib/default.nix b/pkgs/development/ocaml-modules/tcslib/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, ocamlPackages, buildOasisPackage }:

Oh OK I thought that would be handled further up in the path e.g. `ocamlPackages` already containing the package set for the "correct" version
