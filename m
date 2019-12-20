From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Fri, 20 Dec 2019 11:22:17 +0000
Message-ID: <74818.rc360332694@nixpkgs.nixlore.dev>
In-Reply-To: <74818.rc352469999@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev> <74818.rc352469999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#discussion_r360332694
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "irmin";
> +  version = "1.4.0";
> +
> +  minimumOCamlVersion = "4.03";
> +
> +  src = fetchFromGitHub {

Yes.
