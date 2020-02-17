From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Mon, 17 Feb 2020 21:58:02 +0000
Message-ID: <72029.rc380378493@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc374940286@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc374940286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r380378493
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +              <literal>TPM2_PKCS11_TCTI</literal>
> +            </para>
> +          </listitem>
> +        </itemizedlist>
> +      '';
> +      type = lib.types.submodule ({
> +        options = {
> +          enable = lib.mkEnableOption "common TPM2 TCTI environment variables";

Can do.
