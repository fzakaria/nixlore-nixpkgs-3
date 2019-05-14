From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyancat: init at 1.5.2
Date: Tue, 14 May 2019 11:33:22 +0000
Message-ID: <61356.rc283751837@nixpkgs.nixlore.dev>
In-Reply-To: <61356.rc283577031@nixpkgs.nixlore.dev>
References: <61356@nixpkgs.nixlore.dev> <61356.rc283577031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61356#discussion_r283751837
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nyancat/default.nix b/pkgs/tools/misc/nyancat/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "nyancat-${version}";

Ah, that's nice.
