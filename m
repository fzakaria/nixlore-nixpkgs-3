From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Mon, 02 Dec 2019 08:39:04 +0000
Message-ID: <74818.rc352469999@nixpkgs.nixlore.dev>
In-Reply-To: <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev> <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#discussion_r352469999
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

The released sources from <https://github.com/mirage/irmin/releases/download/1.4.0/irmin-1.4.0.tbz> have correct version information.
