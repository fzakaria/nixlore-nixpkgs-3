From: "cfsmp3" <cfsmp3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Added package libvmaf.
Date: Tue, 08 Oct 2019 05:18:29 +0000
Message-ID: <70692.rc332338743@nixpkgs.nixlore.dev>
In-Reply-To: <70692.rc332333846@nixpkgs.nixlore.dev>
References: <70692@nixpkgs.nixlore.dev> <70692.rc332333846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70692#discussion_r332338743
X-GitHub-Login: cfsmp3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmaf/default.nix b/pkgs/development/libraries/libvmaf/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, autoconf, automake, intltool, libtool, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libvmaf";

Changed.
