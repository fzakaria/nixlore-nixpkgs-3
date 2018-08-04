From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:44:57 +0000
Message-ID: <44459.rc207711932@nixpkgs.nixlore.dev>
In-Reply-To: <44459.rc207711138@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev> <44459.rc207711138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#discussion_r207711932
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/b2sum/default.nix b/pkgs/tools/security/b2sum/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, openmp }:
> +
> +stdenv.mkDerivation rec {
> +  version = "20160619";

oh my, why didn’t they make a new release then :/
we should probably tell the Homebrew people
