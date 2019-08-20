From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Tue, 20 Aug 2019 05:39:14 +0000
Message-ID: <65492.rc315513151@nixpkgs.nixlore.dev>
In-Reply-To: <65492.rc314999597@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.rc314999597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r315513151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, glib, ronn, curl, id3lib, libxml2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "castget";
> +  version = "1_2_4";

Fixed.
