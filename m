From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pam: Add nodelay option
Date: Tue, 28 Apr 2020 21:58:22 +0000
Message-ID: <80896.rc416949088@nixpkgs.nixlore.dev>
In-Reply-To: <80896.patch.dc1efa99a08e@nixpkgs.nixlore.dev>
References: <80896@nixpkgs.nixlore.dev> <80896.patch.dc1efa99a08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80896#discussion_r416949088
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -219,6 +219,14 @@ let
>          '';
>        };
>  
> +      nodelay = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          Wheather the delay after typing a wrong password should be disabled.

           Whether the delay after typing a wrong password should be disabled.
