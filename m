From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic: 1.6.1 -> unstable-2019-08-13
Date: Mon, 12 Aug 2019 04:21:55 +0000
Message-ID: <66469.rc312777090@nixpkgs.nixlore.dev>
In-Reply-To: <66469.rc312776585@nixpkgs.nixlore.dev>
References: <66469@nixpkgs.nixlore.dev> <66469.rc312776585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66469#discussion_r312777090
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -1,36 +1,39 @@
> [...]
>  }:
>  
>  with lib;
>  
>  stdenv.mkDerivation rec {
>    name = "blackmagic-${version}";
> -  version = "1.6.1";
> +  version = "2019-07-28";

This is how I originally had things but @worldofpeace asked me to change it to use a date :) I'm happy to put it back if that's desired though.
