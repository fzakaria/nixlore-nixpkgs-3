From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roundcube: init at 1.3.7
Date: Wed, 26 Sep 2018 13:33:28 +0000
Message-ID: <47270.rc220563193@nixpkgs.nixlore.dev>
In-Reply-To: <47270.patch.e387f2506ba4@nixpkgs.nixlore.dev>
References: <47270@nixpkgs.nixlore.dev> <47270.patch.e387f2506ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47270#discussion_r220563193
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roundcube/default.nix b/pkgs/servers/roundcube/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {

OK. I will try to change that
