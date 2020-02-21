From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.printbox: 0.2 -> 0.4
Date: Fri, 21 Feb 2020 15:01:01 +0000
Message-ID: <73705.rc382628483@nixpkgs.nixlore.dev>
In-Reply-To: <73705.patch.3846517b9be6@nixpkgs.nixlore.dev>
References: <73705@nixpkgs.nixlore.dev> <73705.patch.3846517b9be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73705#discussion_r382628483
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
> @@ -1,19 +1,19 @@
> -{ lib, fetchFromGitHub, buildDunePackage, ocaml, mdx }:
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml, mdx, uucp, uutf }:

`mdx` is no longer needed.
