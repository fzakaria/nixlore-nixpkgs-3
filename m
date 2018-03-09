From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:46:00 +0000
Message-ID: <36274.rc173486031@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173486031
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
>    # Enable touchpad support.
>    # services.xserver.libinput.enable = true;
>  
> -  # Enable the KDE Desktop Environment.
> -  # services.xserver.displayManager.sddm.enable = true;
> -  # services.xserver.desktopManager.plasma5.enable = true;
> +  # Enable graphical acceleration for NVIDIA GPUs (requires unfree
> +  # packages, see above).

:-1: this information is too likely to get out of date, and really can't cover all the important cases. This should lead to external documentation.
