From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Sun, 25 Feb 2018 10:07:46 +0000
Message-ID: <35439.rc170448054@nixpkgs.nixlore.dev>
In-Reply-To: <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev> <35439.patch.84adbd0d9849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#discussion_r170448054
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/default.nix b/pkgs/development/ocaml-modules/janestreet/default.nix
> @@ -34,8 +32,7 @@ rec {
>      meta.description = "OCaml AST used by Jane Street ppx rewriters";
>    } // (if lib.versionAtLeast ocaml.version "4.06"

This test should be dropped.
