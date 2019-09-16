From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpustat: init at 0.02.09
Date: Mon, 16 Sep 2019 22:51:22 +0000
Message-ID: <68917.rc324918195@nixpkgs.nixlore.dev>
In-Reply-To: <68917.patch.d0c6414938ee@nixpkgs.nixlore.dev>
References: <68917@nixpkgs.nixlore.dev> <68917.patch.d0c6414938ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68917#discussion_r324918195
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpustat/default.nix b/pkgs/os-specific/linux/cpustat/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchurl, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "cpustat";
> +  version = "0.02.09";
> +  src = fetchurl {

please use whitespace between the attributes.
