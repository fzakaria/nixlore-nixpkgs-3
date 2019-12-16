From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screamingfrogseospider: init at 12.4
Date: Mon, 16 Dec 2019 16:08:06 +0000
Message-ID: <65437.rc358320039@nixpkgs.nixlore.dev>
In-Reply-To: <65437.patch.737fda2de531@nixpkgs.nixlore.dev>
References: <65437@nixpkgs.nixlore.dev> <65437.patch.737fda2de531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65437#discussion_r358320039
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screamingfrogseospider/default.nix b/pkgs/tools/misc/screamingfrogseospider/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, fetchurl, dpkg, oraclejre }:

Just out of curiosity, other JREs don't work?
