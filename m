From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.jupyter: init at f886e34
Date: Wed, 21 Jun 2023 12:11:27 +0000
Message-ID: <82203.rc1236898349@nixpkgs.nixlore.dev>
In-Reply-To: <82203.patch.bdd0db9f1724@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev> <82203.patch.bdd0db9f1724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203#discussion_r1236898349
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jupyter/default.nix b/pkgs/development/ocaml-modules/jupyter/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +buildDunePackage rec {
> +  pname = "jupyter";
> +  version = "2.8.2";
> +
> +  minimumOCamlVersion = "4.10";
> +  duneVersion = "3";

You probably want to update those versions.
