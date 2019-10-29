From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 21:19:08 +0000
Message-ID: <72029.rc340330946@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc340036425@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc340036425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340330946
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,120 @@
> [...]
> +          };
> +
> +          setEnvironmentVariables = lib.mkOption {
> +            description = ''
> +              Set common environment variables to use the tpm2-abrmd resource manager
> +              The variables are
> +                - TPM2TOOLS_TCTI
> +                - TPM2_PKCS11_TCTI

Thanks for the hint.
