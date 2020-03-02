From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gleam: 0.6.0 -> 0.7.1
Date: Mon, 02 Mar 2020 14:21:50 +0000
Message-ID: <81501.rc386420050@nixpkgs.nixlore.dev>
In-Reply-To: <81501.rc386311201@nixpkgs.nixlore.dev>
References: <81501@nixpkgs.nixlore.dev> <81501.rc386311201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81501#discussion_r386420050
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
> @@ -1,19 +1,19 @@
> -{ stdenv, rustPlatform, fetchFromGitHub, Security }:
> +{pkgs,  stdenv, rustPlatform, fetchFromGitHub, Security }:

Of, course, I just inserted it to have access to `pkgs.lib.fakeSha256` during updating the hashes, it was not meant to slip through…
