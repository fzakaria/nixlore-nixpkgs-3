From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pam option to enable Google Authenticator
Date: Fri, 09 Feb 2018 17:34:03 +0000
Message-ID: <34728.rc167294855@nixpkgs.nixlore.dev>
In-Reply-To: <34728.rc167163823@nixpkgs.nixlore.dev>
References: <34728@nixpkgs.nixlore.dev> <34728.rc167163823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34728#discussion_r167294855
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -46,6 +46,16 @@ let
>          '';
>        };
>  
> +      google2FA = mkOption {

The additional namespace is a very good idea.

`authenticator` seemed like a longish word. I have very little idea about conventions here. I am happy to change it.
