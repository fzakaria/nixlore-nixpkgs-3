From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: 0.76 -> 0.77
Date: Sat, 11 Feb 2017 18:47:46 +0000
Message-ID: <22537.rc100674172@nixpkgs.nixlore.dev>
In-Reply-To: <22537.patch.36d6a3041a3f@nixpkgs.nixlore.dev>
References: <22537@nixpkgs.nixlore.dev> <22537.patch.36d6a3041a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22537#discussion_r100674172
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
> @@ -1,20 +1,24 @@
> -{ stdenv, fetchFromGitHub, sqlite, readline, asciidoc, SDL, SDL_gfx }:
> +{ stdenv, lib, fetchFromGitHub, sqlite, readline, asciidoc, SDL, SDL_gfx }:

Why not `stdenv.lib`?
