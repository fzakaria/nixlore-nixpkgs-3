From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-insta: init at 0.16.0
Date: Thu, 18 Jun 2020 06:33:42 +0000
Message-ID: <74487.rc441997698@nixpkgs.nixlore.dev>
In-Reply-To: <74487.patch.030fd3ca0cbb@nixpkgs.nixlore.dev>
References: <74487@nixpkgs.nixlore.dev> <74487.patch.030fd3ca0cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74487#discussion_r441997698
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-insta/default.nix b/pkgs/development/tools/rust/cargo-insta/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, runCommand }:

`stdenv` does not seem to be used in this derivation?
