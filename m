From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastel: init at 0.5.3
Date: Tue, 03 Sep 2019 00:29:06 +0000
Message-ID: <67960.rc320058996@nixpkgs.nixlore.dev>
In-Reply-To: <67960.rc320051277@nixpkgs.nixlore.dev>
References: <67960@nixpkgs.nixlore.dev> <67960.rc320051277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67960#discussion_r320058996
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pastel-rs/default.nix b/pkgs/tools/misc/pastel-rs/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  name = "pastel-rs";

looks like it should just be `pastel`. https://repology.org/project/pastel/versions
