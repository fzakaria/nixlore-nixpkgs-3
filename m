From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 15:40:47 +0000
Message-ID: <36274.rc173484503@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173484503
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -595,41 +655,172 @@ sub multiLineList {
> [...]
>  
> -  # Enable sound.
> +  # Enable ALSA. This option will add ALSA tools to your
> +  # systemPackages and make ALSA settings such as volume persistent
> +  # across reboots. Not enabling this doesn't actually disable sound
> +  # output via ALSA because ALSA is the default sound API of the Linux
> +  # kernel. Also see `sound.mediaKeys.enable` in configuration.nix(5).
> +  #

:+1:
