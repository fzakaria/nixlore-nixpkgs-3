From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 20:01:34 +0000
Message-ID: <19209.rc82271541@nixpkgs.nixlore.dev>
In-Reply-To: <19209.rc82256614@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.rc82256614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82271541
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
> @@ -13,8 +13,7 @@ in {
>      default = false;
>      example = true;
>      description = ''
> -      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, first
> -      "export RXVT_SOCKET=/run/user/$(id -u)/urxvtd-socket" then run
> +      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, run
>        "urxvtc".

@Mic92 Seems like a separate issue, then. Want to open one? I'll happily revise this documentation once that's available.
