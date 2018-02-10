From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] boot.kernel.features: add nixos option for setting kernel features
Date: Sat, 10 Feb 2018 00:50:50 +0000
Message-ID: <34791.rc167380636@nixpkgs.nixlore.dev>
In-Reply-To: <34791.rc167379977@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev> <34791.rc167379977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791#discussion_r167380636
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -21,6 +23,15 @@ in
>  
>    options = {
>  
> +    boot.kernel.features = mkOption {
> +      default = {};
> +      example = literalExample "{ debug = true; }";
> +      description = ''
> +        This option allows to enable or certain kernel features.

Thanks!
