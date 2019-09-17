From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Tue, 17 Sep 2019 09:14:28 +0000
Message-ID: <68921.rc325061988@nixpkgs.nixlore.dev>
In-Reply-To: <68921.rc324863080@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.rc324863080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r325061988
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pastel/default.nix b/pkgs/applications/misc/pastel/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, Security }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pastel";
> +  version = "v0.5.3";

Fixed.
