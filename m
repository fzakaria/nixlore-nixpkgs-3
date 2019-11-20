From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Wed, 20 Nov 2019 14:26:36 +0000
Message-ID: <73530.rc348510679@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r348510679
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -39,6 +39,15 @@ in
>  
>  {
>    options = {
> +    hardware.nvidia.powerManagement.enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Experimental power management though systemd. For more information, see

through
