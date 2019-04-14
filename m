From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exonerate: init at 2.4.0
Date: Sun, 14 Apr 2019 01:36:05 +0000
Message-ID: <58377.rc275137585@nixpkgs.nixlore.dev>
In-Reply-To: <58377.patch.6a8c9bff8fd4@nixpkgs.nixlore.dev>
References: <58377@nixpkgs.nixlore.dev> <58377.patch.6a8c9bff8fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58377#discussion_r275137585
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/exonerate/default.nix b/pkgs/applications/science/biology/exonerate/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, glib, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.4.0";
> +  name = "exonerate-${version}";

`name` -> `pname` please.
