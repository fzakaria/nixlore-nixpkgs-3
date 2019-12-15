From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Sun, 15 Dec 2019 14:02:07 +0000
Message-ID: <75522.rc357981045@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356872207@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356872207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r357981045
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> -{ stdenv, fetchurl, pkgs, lib }:
> +{
> +  stdenv, fetchurl, lib,

not a huge fan what the `nixpkgs-fmt` output looks like, but did it anyways.
