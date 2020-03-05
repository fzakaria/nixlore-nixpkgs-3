From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8125: init at 9.003.02
Date: Thu, 05 Mar 2020 23:59:21 +0000
Message-ID: <81835.rc388634248@nixpkgs.nixlore.dev>
In-Reply-To: <81835.rc388520807@nixpkgs.nixlore.dev>
References: <81835@nixpkgs.nixlore.dev> <81835.rc388520807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r388634248
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchFromGitHub, kernel }:
> +
> +stdenv.mkDerivation rec {
> +  name = "r8125-${kernel.version}-${version}";

I was thinking it would be better to use my mirror so that if the AUR lags behind, I wouldn't be blocked when updating the nix module. (seeing as I'm listing myself as a maintainer on this module).
I don't really mind either way.
