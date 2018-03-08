From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Thu, 08 Mar 2018 23:11:32 +0000
Message-ID: <36274.rc173322050@nixpkgs.nixlore.dev>
In-Reply-To: <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.patch.8f3724ad2d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173322050
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -564,10 +564,14 @@ sub multiLineList {
> [...]
> +  # Define your hostname.
> +  # networking.hostName = "nixos";
> +
> +  # Enable wireless support via wpa_supplicant.
> +  # networking.wireless.enable = true;
>  
>    # Select internationalisation properties.
> +

I think these newlines confuse it, where without the newline it is clearly tied to the section.
