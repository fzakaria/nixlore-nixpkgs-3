From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.15.16 -> 0.15.26
Date: Sun, 02 Jul 2017 13:07:23 +0000
Message-ID: <27047.rc125182995@nixpkgs.nixlore.dev>
In-Reply-To: <27047.patch.a72c1e4e1c1f@nixpkgs.nixlore.dev>
References: <27047@nixpkgs.nixlore.dev> <27047.patch.a72c1e4e1c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27047#discussion_r125182995
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -10,7 +10,7 @@ assert releaseType == "alpha" || releaseType == "headless" || releaseType == "de
>  
>  with stdenv.lib;
>  let
> -  version = if releaseType != "demo" then "0.15.16" else "0.14.23";
> +  version = if releaseType != "demo" then "0.15.26" else "0.15.25";

What's so special about this package that it requires the concept of a "demo"? Please add a comment in the source code, if this feature really needs to be there.
