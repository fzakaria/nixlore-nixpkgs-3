From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-xbuild: 0.5.12 -> 0.5.13
Date: Thu, 11 Jul 2019 08:08:00 +0000
Message-ID: <64531.rc302413424@nixpkgs.nixlore.dev>
In-Reply-To: <64531.rc302407920@nixpkgs.nixlore.dev>
References: <64531@nixpkgs.nixlore.dev> <64531.rc302407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64531#discussion_r302413424
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-xbuild/default.nix b/pkgs/development/tools/rust/cargo-xbuild/default.nix
> @@ -1,19 +1,19 @@
> -{ stdenv, fetchFromGitHub, rustPlatform }:
> +{ lib, fetchFromGitHub, rustPlatform }:

Updated as your suggestion, thank you!
