From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.printbox: 0.2 -> 0.4
Date: Mon, 24 Feb 2020 09:02:22 +0000
Message-ID: <73705.rc383142109@nixpkgs.nixlore.dev>
In-Reply-To: <73705.patch.3846517b9be6@nixpkgs.nixlore.dev>
References: <73705@nixpkgs.nixlore.dev> <73705.patch.3846517b9be6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73705#discussion_r383142109
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/printbox/default.nix b/pkgs/development/ocaml-modules/printbox/default.nix
> @@ -1,24 +1,24 @@
> -{ lib, fetchFromGitHub, buildDunePackage, ocaml, mdx }:
> +{ lib, fetchFromGitHub, buildDunePackage, ocaml, uucp, uutf }:

```suggestion
{ lib, fetchFromGitHub, buildDunePackage, uucp, uutf }:
```
