From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pam option to enable Google Authenticator
Date: Fri, 09 Feb 2018 22:17:13 +0000
Message-ID: <34728.rc167360582@nixpkgs.nixlore.dev>
In-Reply-To: <34728.rc167163823@nixpkgs.nixlore.dev>
References: <34728@nixpkgs.nixlore.dev> <34728.rc167163823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34728#discussion_r167360582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -46,6 +46,16 @@ let
>          '';
>        };
>  
> +      google2FA = mkOption {

For me it was more about being consistent with what upstream calls it.
