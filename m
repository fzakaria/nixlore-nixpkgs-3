From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpointerbarrier: init at 17.10
Date: Mon, 23 Oct 2017 13:11:14 +0000
Message-ID: <30721.rc146258506@nixpkgs.nixlore.dev>
In-Reply-To: <30721.patch.90729600a8b2@nixpkgs.nixlore.dev>
References: <30721@nixpkgs.nixlore.dev> <30721.patch.90729600a8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30721#discussion_r146258506
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpointerbarrier/default.nix b/pkgs/tools/X11/xpointerbarrier/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, xorg, fetchurl }:
> +stdenv.mkDerivation rec {
> +  name = "xpointerbarrier-${version}";
> +  version = "17.10";
> +
> +  src = fetchurl {

Can we use fetchFromGitHub here instead?
