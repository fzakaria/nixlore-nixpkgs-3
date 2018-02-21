From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Wed, 21 Feb 2018 17:07:48 +0000
Message-ID: <25658.rc169709304@nixpkgs.nixlore.dev>
In-Reply-To: <25658.patch.99a55979cc6e@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev> <25658.patch.99a55979cc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#discussion_r169709304
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, ocaml, jbuilder, findlib }:
> +
> +{ name, version ? "0.9.0", buildInputs ? [], hash, meta, ...}@args:

@mt-caret If you change all the package versions at once you should start by changing the default argument here.
