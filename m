From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: 0.7 -> 0.8.0
Date: Sun, 26 Aug 2018 12:49:00 +0000
Message-ID: <45639.rc212825172@nixpkgs.nixlore.dev>
In-Reply-To: <45639.patch.d147053127c4@nixpkgs.nixlore.dev>
References: <45639@nixpkgs.nixlore.dev> <45639.patch.d147053127c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45639#discussion_r212825172
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/dex/default.nix b/pkgs/tools/X11/dex/default.nix
> @@ -1,18 +1,19 @@
> -{ stdenv, fetchFromGitHub, python3 }:
> +{ stdenv, fetchFromGitHub, python3, sphinx }:

no need to add `sphinx` here, you can reference it as `python3.pkgs.sphinx`, so the argument `python3` is enough.
