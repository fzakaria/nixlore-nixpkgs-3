From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 13:33:48 +0000
Message-ID: <72029.rc392229610@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc374943047@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc374943047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392229610
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +      });
> +    };
> +
> +    pkcs11 = lib.mkOption {
> +      description = "TPM2 PKCS#11 module support";
> +      type = lib.types.submodule ({
> +        options = {
> +          enable = lib.mkEnableOption "TPM2 PKCS#11 tool and shared library in system path";

Done.
