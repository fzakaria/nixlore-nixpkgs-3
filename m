From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.ocamlearlybird: init at 0.1.5; ocamlPackages.angstrom: 0.10.0 -> 0.12.1
Date: Mon, 28 Oct 2019 16:16:28 +0000
Message-ID: <72171.rc339657985@nixpkgs.nixlore.dev>
In-Reply-To: <72171.patch.a0f12b059af4@nixpkgs.nixlore.dev>
References: <72171@nixpkgs.nixlore.dev> <72171.patch.a0f12b059af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72171#discussion_r339657985
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom-unix/default.nix b/pkgs/development/ocaml-modules/angstrom-unix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "angstrom-unix";
> +  version = "0.12.1";
> +
> +  minimumOCamlVersion = "4.03";
> +
> +  src = fetchFromGitHub {

This is “angstrom.src”.
