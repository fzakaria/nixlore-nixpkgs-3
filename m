From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Thu, 23 Feb 2017 23:31:54 +0000
Message-ID: <22770.rc102846491@nixpkgs.nixlore.dev>
In-Reply-To: <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev> <22770.patch.cbe765043f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#discussion_r102846491
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -0,0 +1,69 @@
> +{stdenv, fetchurl, qt57, ncurses, xorg, zlib, python27Packages}:

```{ stdenv, fetchurl, qtbase, qtx11extras, ncurses, xorg, zlib, python27Packages }:```
