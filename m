From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: init at 2018-10-11
Date: Tue, 30 Oct 2018 16:44:11 +0000
Message-ID: <49467.rc229388367@nixpkgs.nixlore.dev>
In-Reply-To: <49467.patch.c8c77476dc32@nixpkgs.nixlore.dev>
References: <49467@nixpkgs.nixlore.dev> <49467.patch.c8c77476dc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49467#discussion_r229388367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, curl, libnotify, gdk_pixbuf }:
> +
> +stdenv.mkDerivation rec {
> +  version = "ad2fd0aad3f4f1a25add1b8c2f179e8859885873";

You should use `cmusfm-unstable-yyyy-mm-dd`, see the manual section on [package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming).
