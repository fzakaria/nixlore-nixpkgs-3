From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netris: init at 0.52
Date: Mon, 04 May 2020 12:15:52 +0000
Message-ID: <85382.rc419392139@nixpkgs.nixlore.dev>
In-Reply-To: <85382.patch.8d521aa9c62d@nixpkgs.nixlore.dev>
References: <85382@nixpkgs.nixlore.dev> <85382.patch.8d521aa9c62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85382#discussion_r419392139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/netris/default.nix b/pkgs/games/netris/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, ncurses }:
> +
> +stdenv.mkDerivation {
> +  name = "netris";

This should be `pname = "…";`.
