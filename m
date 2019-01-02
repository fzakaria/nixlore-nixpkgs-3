From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade Anydesk package to version 4.0.1
Date: Wed, 02 Jan 2019 16:02:03 +0000
Message-ID: <52992.rc244775278@nixpkgs.nixlore.dev>
In-Reply-To: <52992.rc244551254@nixpkgs.nixlore.dev>
References: <52992@nixpkgs.nixlore.dev> <52992.rc244551254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52992#discussion_r244775278
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/anydesk/default.nix b/pkgs/applications/networking/remote/anydesk/default.nix
> @@ -1,10 +1,10 @@
> [...]
> -, lsb-release }:
> +, lsb-release, freetype, fontconfig, pangox_compat, polkit, polkit_gnome }:
>  
>  let
>    sha256 = {
> -    "x86_64-linux" = "0g19sac4j3m1nf400vn6qcww7prqg2p4k4zsj74i109kk1396aa2";
> +    "x86_64-linux" = "08kdxsg9npb1nmlr2jyq7p238735kqkp7c5xckxn6rc4cp12n2y2";
>      "i686-linux"   = "1dd4ai2pclav9g872xil3x67bxy32gvz9pb3w76383pcsdh5zh45";

I've done it, thanks
