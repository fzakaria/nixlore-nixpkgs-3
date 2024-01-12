From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Fri, 12 Jan 2024 21:59:28 +0000
Message-ID: <35536.rc1450962686@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r1450962686
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, dovecot, openssl }:
> +{ lib, stdenv, fetchpatch, fetchurl, dovecot, openssl }:

I don't think this is used.
