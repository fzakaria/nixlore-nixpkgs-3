From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tewisay: init at git-2017-04-14
Date: Tue, 16 Jan 2018 22:18:08 +0000
Message-ID: <33488.rc161903594@nixpkgs.nixlore.dev>
In-Reply-To: <33488.rc161601688@nixpkgs.nixlore.dev>
References: <33488@nixpkgs.nixlore.dev> <33488.rc161601688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33488#discussion_r161903594
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
> +
> +buildGoPackage rec {
> +  name = "tewisay-unstable-${version}";

Sorry, that's good like this in fact... (https://nixos.org/nixpkgs/manual/#sec-package-naming)
