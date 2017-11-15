From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nghttpx: add module for the nghttpx proxy server
Date: Wed, 15 Nov 2017 15:32:37 +0000
Message-ID: <31680.rc151160312@nixpkgs.nixlore.dev>
In-Reply-To: <31680.rc151115822@nixpkgs.nixlore.dev>
References: <31680@nixpkgs.nixlore.dev> <31680.rc151115822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31680#discussion_r151160312
X-GitHub-Login: ixmatus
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

I was following an example, can't remember which, I think it was the `nginx` module. I personally don't think it's that important so if you're questioning its importance I'm happy to simplify and remove it.
