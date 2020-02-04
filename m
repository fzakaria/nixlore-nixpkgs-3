From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 04 Feb 2020 21:50:14 +0000
Message-ID: <72029.rc374942714@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r374942714
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +          deviceConf = lib.mkOption {
> +            description = "Configuration part of the device TCTI, e.g. the path to the TPM device";
> +            type = lib.types.str;
> +            default = "/dev/tpmrm0";
> +          };
> +
> +          tabrmdConf = lib.mkOption {
> +            description = "Configuration part of the tabrmd TCTI, like the D-Bus bus name";

Same for this option.
