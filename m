From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Fri, 03 Aug 2018 14:52:42 +0000
Message-ID: <44029.rc207570634@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207570634
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,75 @@
> +{ stdenv, coreutils, requireFile, patchelf, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:

Can remove `patchelf`, `coreutils` and `requireFile` from here
