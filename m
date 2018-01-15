From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 9.2.0 -> 12.2.2
Date: Mon, 15 Jan 2018 13:39:00 +0000
Message-ID: <33894.rc161520240@nixpkgs.nixlore.dev>
In-Reply-To: <33894.rc161519624@nixpkgs.nixlore.dev>
References: <33894@nixpkgs.nixlore.dev> <33894.rc161519624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33894#discussion_r161520240
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, cmake }:
> +{ stdenv, fetchFromGitHub, cmake, sharedLibrary ? false }:

This variable does not have an effect on this derivation, was this added by mistake?
