From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dua: init at 2.1.5
Date: Mon, 01 Jul 2019 11:31:09 +0000
Message-ID: <63656.rc298999325@nixpkgs.nixlore.dev>
In-Reply-To: <63656.patch.b8b0dac23c06@nixpkgs.nixlore.dev>
References: <63656@nixpkgs.nixlore.dev> <63656.patch.b8b0dac23c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63656#discussion_r298999325
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, darwin
> +, rustPlatform, fetchFromGitHub
> +, openssl, pkgconfig }:

Please remove unused arguments.
