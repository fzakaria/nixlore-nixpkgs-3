From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell-hist: init at 0.1.0
Date: Mon, 13 May 2019 05:59:41 +0000
Message-ID: <61373.rc283195563@nixpkgs.nixlore.dev>
In-Reply-To: <61373.patch.30e58a38ce8a@nixpkgs.nixlore.dev>
References: <61373@nixpkgs.nixlore.dev> <61373.patch.30e58a38ce8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61373#discussion_r283195563
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shell-hist/default.nix b/pkgs/tools/misc/shell-hist/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage {
> +  name = "shell-hist";

pname
