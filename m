From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 27 Dec 2019 13:37:41 +0000
Message-ID: <73885.rc361665014@nixpkgs.nixlore.dev>
In-Reply-To: <73885.rc361232817@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.rc361232817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r361665014
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,37 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +
> +        description = ''
> +          Enables the tuxedo-keyboard driver.
> +          
> +          To configure the driver, pass the options to the `boot.kernelParams` configuration.

Thanks for pointing me there. I wasn't aware how the docs were made :) Wdyt about this? 9d818dc4846a1f779dddf000c6ef9aa54916d2e5
