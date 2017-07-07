From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttf_envy_code_r: init at preview7
Date: Fri, 07 Jul 2017 14:16:51 +0000
Message-ID: <27165.rc126157479@nixpkgs.nixlore.dev>
In-Reply-To: <27165.patch.208edec09a91@nixpkgs.nixlore.dev>
References: <27165@nixpkgs.nixlore.dev> <27165.patch.208edec09a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27165#discussion_r126157479
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13096,6 +13096,8 @@ with pkgs;
>  
>    ttf_bitstream_vera = callPackage ../data/fonts/ttf-bitstream-vera { };
>  
> +  ttf_envy_code_r = callPackage ../data/fonts/ttf-envy-code-r {};

Any particular reason for underscores?  Dashes are preferred nowadays:  http://nixos.org/nixpkgs/manual/#sec-package-naming
