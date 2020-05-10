From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-direnv: init at 1.0.0
Date: Sun, 10 May 2020 17:17:13 +0000
Message-ID: <87475.rc422673184@nixpkgs.nixlore.dev>
In-Reply-To: <87475.rc422638852@nixpkgs.nixlore.dev>
References: <87475@nixpkgs.nixlore.dev> <87475.rc422638852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87475#discussion_r422673184
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, gnugrep, nix }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nix-direnv";
> +  version = "1.0.0";

I see the PR title has the fixed version number now (by @Mic92), but the commit message is still `nix-direnv: init at 2020.04.20`.
