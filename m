From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Sat, 11 Feb 2017 22:13:39 +0000
Message-ID: <22634.rc100678163@nixpkgs.nixlore.dev>
In-Reply-To: <22634.rc100589231@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev> <22634.rc100589231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#discussion_r100678163
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
> @@ -0,0 +1,56 @@
> [...]
> +  options = {
> +    security.dhparams = mkOption {
> +      description =
> +        ''
> +          Diffie-Hellman parameters to generate.
> +
> +          The value is the size (in bits) of the DH params to generate. The
> +          generated DH params path can be found in `${dir}/[name].pem`

Fixed, thanks!
