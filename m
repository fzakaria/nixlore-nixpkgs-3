From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Wed, 15 Nov 2017 12:47:42 +0000
Message-ID: <31680.rc151115822@nixpkgs.nixlore.dev>
In-Reply-To: <31680.patch.011b4609d908@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev> <31680.patch.011b4609d908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680#discussion_r151115822
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
> @@ -0,0 +1,160 @@
> [...]
> +      default     = "";
> +      description = ''
> +        Extra configuration options to be appended to the generated
> +        configuration file.
> +      '';
> +    };
> +
> +    user = lib.mkOption {

Is there an important use case for making user/group configurable?
