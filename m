From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Thu, 04 Oct 2018 23:53:05 +0000
Message-ID: <45030.rc222860428@nixpkgs.nixlore.dev>
In-Reply-To: <45030.rc222856290@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.rc222856290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r222860428
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -72,7 +72,7 @@ installPhase() {
>          mkdir -p $bin/lib/xorg/modules/drivers
>          cp -p nvidia_drv.so $bin/lib/xorg/modules/drivers
>          mkdir -p $bin/lib/xorg/modules/extensions
> -        cp -p libglx.so.* $bin/lib/xorg/modules/extensions
> +        cp -p libglxserver_nvidia.so* $bin/lib/xorg/modules/extensions

Sorry about that, I don't normally use 3xx drivers on my machine anymore so I kinda just forgot about that.
