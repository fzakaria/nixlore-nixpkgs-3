From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trezord: 2.0.12 -> 2.0.19 and nixos/trezord: revised and updated udev rules
Date: Fri, 14 Sep 2018 21:20:55 +0000
Message-ID: <46658.rc217845637@nixpkgs.nixlore.dev>
In-Reply-To: <46658.patch.d5036bd5d5e0@nixpkgs.nixlore.dev>
References: <46658@nixpkgs.nixlore.dev> <46658.patch.d5036bd5d5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46658#discussion_r217845637
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trezord/default.nix b/pkgs/servers/trezord/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoPackage rec {
>    name = "trezord-go-${version}";
> -  version = "2.0.12";
> +  version = "2.0.19"

Missed semicolon.
