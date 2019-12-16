From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screamingfrogseospider: init at 12.4
Date: Mon, 16 Dec 2019 16:54:21 +0000
Message-ID: <65437.rc358347441@nixpkgs.nixlore.dev>
In-Reply-To: <65437.rc358320039@nixpkgs.nixlore.dev>
References: <65437@nixpkgs.nixlore.dev> <65437.rc358320039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65437#discussion_r358347441
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/screamingfrogseospider/default.nix b/pkgs/tools/misc/screamingfrogseospider/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, lib, fetchurl, dpkg, oraclejre }:

At the time, only oraclejre and jetbrains jres had support for OpenJFX and the jetbrains jre straight up didn't work. IIRC at the time this was still in flux, so will review again given that it's been a few months.
