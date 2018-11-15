From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bashdb: 4.4-0.94 -> 4.4-1.0.0
Date: Thu, 15 Nov 2018 14:01:31 +0000
Message-ID: <49754.rc233851457@nixpkgs.nixlore.dev>
In-Reply-To: <49754.rc233442073@nixpkgs.nixlore.dev>
References: <49754@nixpkgs.nixlore.dev> <49754.rc233442073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49754#discussion_r233851457
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,13 +1,17 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl, python36Packages }:

Good idea. Fixed that.
