From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: init at 2018-02-09
Date: Fri, 16 Feb 2018 00:16:17 +0000
Message-ID: <34840.rc168647664@nixpkgs.nixlore.dev>
In-Reply-To: <34840.patch.97700fe81162@nixpkgs.nixlore.dev>
References: <34840@nixpkgs.nixlore.dev> <34840.patch.97700fe81162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34840#discussion_r168647664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, cargo, cmake, sphinx, gzip, lib, prefix ? "uutils-" }:

`gzip` is not needed
