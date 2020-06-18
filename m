From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-insta: init at 0.16.0
Date: Thu, 18 Jun 2020 11:49:40 +0000
Message-ID: <74487.rc442167549@nixpkgs.nixlore.dev>
In-Reply-To: <74487.patch.030fd3ca0cbb@nixpkgs.nixlore.dev>
References: <74487@nixpkgs.nixlore.dev> <74487.patch.030fd3ca0cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74487#discussion_r442167549
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-insta/default.nix b/pkgs/development/tools/rust/cargo-insta/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, rustPlatform, fetchFromGitHub, runCommand }:

`runCommand` can now go as well.
