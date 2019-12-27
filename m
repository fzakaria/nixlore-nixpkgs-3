From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Fri, 27 Dec 2019 16:52:51 +0000
Message-ID: <73885.rc361704156@nixpkgs.nixlore.dev>
In-Reply-To: <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.patch.b9dd30d02678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r361704156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,42 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +
> +        description = ''
> +          Enables the tuxedo-keyboard driver.
> +
> +          To configure the driver, pass the options to the <literal>boot.kernelParams</literal> configuration.

And I guess here should `<option></option>` be used, because it's an option, but I don't think it gets rendered differently anyways
