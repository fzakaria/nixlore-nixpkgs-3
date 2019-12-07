From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Sat, 07 Dec 2019 19:09:09 +0000
Message-ID: <73885.rc355138366@nixpkgs.nixlore.dev>
In-Reply-To: <73885.rc349509907@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.rc349509907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r355138366
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,30 @@
> [...]
> +# TODO: re-build for the specific kernel
> +# TODO: I am not quite sure IF a module is still needed here since the configurations here could be set directly without this module. 
> +# 
> +#         boot.kernelParams = [
> +#           "tuxedo_keyboard.mode=0"
> +#           "tuxedo_keyboard.brightness=${toString cfg.brightness}"
> +#           "tuxedo_keyboard.color_left=0x${cfg.color}"
> +#         ];

I've added some documentations for these options via: 81ccf61d2251d0e84109f3db364f55ccf29bb270
