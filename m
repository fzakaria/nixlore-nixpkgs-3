From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 11:20:56 +0000
Message-ID: <65222.rc311982992@nixpkgs.nixlore.dev>
In-Reply-To: <65222.rc311755478@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.rc311755478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r311982992
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, fetchurl, libdbi
> -, mysql ? null
> +, mysql ? null, libmysql

with this variant error build libdbiDriversBase
`error: anonymous function at pkgs/development/libraries/libdbi-drivers/default.nix:1:1 called with unexpected argument 'mysql', at lib/customisation.nix:69:12`
