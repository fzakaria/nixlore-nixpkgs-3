From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-kde-theme: init 2017-11-09
Date: Sun, 31 Dec 2017 14:39:31 +0000
Message-ID: <33208.rc159141507@nixpkgs.nixlore.dev>
In-Reply-To: <33208.patch.03ae8444842c@nixpkgs.nixlore.dev>
References: <33208@nixpkgs.nixlore.dev> <33208.patch.03ae8444842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33208#discussion_r159141507
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc-kde/default.nix b/pkgs/misc/themes/arc-kde/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Please add a [`meta` attribute](https://nixos.org/nixpkgs/manual/#chap-meta).
