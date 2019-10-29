From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.ocamlearlybird: init at 0.1.5; ocamlPackages.angstrom: 0.10.0 -> 0.12.1
Date: Tue, 29 Oct 2019 07:17:55 +0000
Message-ID: <72171.rc339919711@nixpkgs.nixlore.dev>
In-Reply-To: <72171.r308308127@nixpkgs.nixlore.dev>
References: <72171@nixpkgs.nixlore.dev> <72171.r308308127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72171#discussion_r339919711
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlearlybird/default.nix b/pkgs/development/ocaml-modules/ocamlearlybird/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "earlybird";
> +  version = "0.1.5";
> +
> +  minimumOCamlVersion = "4.04";
> +
> +  src = fetchFromGitHub {

Would it be better to fetch the release asset from <https://github.com/hackwaly/ocamlearlybird/releases/download/0.1.5/earlybird-0.1.5.tbz>?
