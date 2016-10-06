From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 18:45:16 +0000
Message-ID: <19209.rc82256889@nixpkgs.nixlore.dev>
In-Reply-To: <19209.rc82256614@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.rc82256614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82256889
X-GitHub-Login: Mic92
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

ok just noticed that systemd user services are not documented at all there is only one hint in the emacs module: https://nixos.org/nixos/manual/index.html#idm140737315633488
