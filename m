From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxipng: init at 1.0.0
Date: Mon, 12 Feb 2018 00:15:01 +0000
Message-ID: <34829.rc167456578@nixpkgs.nixlore.dev>
In-Reply-To: <34829.patch.589cb128ec0a@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev> <34829.patch.589cb128ec0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829#discussion_r167456578
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/oxipng/default.nix b/pkgs/tools/graphics/oxipng/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +	version = "1.0.0";

Small nitpick: Please indent with 2 spaces. 😉
