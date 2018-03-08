From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 08 Mar 2018 23:11:06 +0000
Message-ID: <36274.rc173321978@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173321978
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -564,10 +564,14 @@ sub multiLineList {
> [...]
>  $bootLoaderConfig
> -  # networking.hostName = "nixos"; # Define your hostname.
> -  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
> +  # Define your hostname.
> +  # networking.hostName = "nixos";
> +
> +  # Enable wireless support via wpa_supplicant.
> +  # networking.wireless.enable = true;

:+1:
