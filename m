From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jasper: 1.900.1 -> 1.900.2
Date: Wed, 05 Oct 2016 12:48:46 +0000
Message-ID: <19252.rc81964034@nixpkgs.nixlore.dev>
In-Reply-To: <19252.patch.0dd13814519d@nixpkgs.nixlore.dev>
References: <19252@nixpkgs.nixlore.dev> <19252.patch.0dd13814519d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19252#discussion_r81964034
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
> @@ -1,37 +1,17 @@
>  { stdenv, fetchurl, fetchpatch, unzip, libjpeg, autoreconfHook }:

Nit: `unzip` is now unused, as far as I can tell.
