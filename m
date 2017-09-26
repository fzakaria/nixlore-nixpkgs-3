From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: 2016-04-22 -> 2016-12-08
Date: Tue, 26 Sep 2017 17:09:44 +0000
Message-ID: <29644.rc141121333@nixpkgs.nixlore.dev>
In-Reply-To: <29644.rc140275934@nixpkgs.nixlore.dev>
References: <29644@nixpkgs.nixlore.dev> <29644.rc140275934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29644#discussion_r141121333
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mba6x_bl/default.nix b/pkgs/os-specific/linux/mba6x_bl/default.nix
> @@ -1,31 +1,24 @@
> [...]
> -
> -let pkgName = "mba6x_bl";
> -in
> -
>  stdenv.mkDerivation rec {
> -  name = "${pkgName}-${version}";
> -  version = "2016-04-22";
> +  name = "mba6x_bl";

Done!
