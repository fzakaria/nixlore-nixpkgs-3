From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for tuxedo-keyboard LED backlighting.
Date: Mon, 30 Dec 2019 21:47:04 +0000
Message-ID: <73885.rc362104089@nixpkgs.nixlore.dev>
In-Reply-To: <73885.rc361704235@nixpkgs.nixlore.dev>
References: <73885@nixpkgs.nixlore.dev> <73885.rc361704235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73885#discussion_r362104089
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,42 @@
> [...]
> +        description = ''
> +          Enables the tuxedo-keyboard driver.
> +
> +          To configure the driver, pass the options to the <literal>boot.kernelParams</literal> configuration.
> +          There are several parameters you can change. It's best to check at the source code description which options are supported.
> +          You can find all the supported parameters at: <link xlink:href="https://github.com/tuxedocomputers/tuxedo-keyboard#kernelparam" />
> +
> +          In order to use the 'custom' lighting with the maximumg brightness and a color of '0xff0a0a' one would put pass <literal>boot.kernelParams</literal> like this:

Good point. Makes it more readable in the HTML output.
