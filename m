From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 22:58:15 +0000
Message-ID: <84004.rc402643523@nixpkgs.nixlore.dev>
In-Reply-To: <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.patch.79ccc0a546ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402643523
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, guile, texinfo, pkg-config }:
> +
> +assert stdenv.cc.isGNU;
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-json";
> +  version = "0.3.0";

Commit says 3.3.0, but this says 0.3.0.
