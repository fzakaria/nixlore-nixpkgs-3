From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sudo: define extra rules in Nix language
Date: Tue, 16 Jan 2018 08:21:35 +0000
Message-ID: <33905.rc161684671@nixpkgs.nixlore.dev>
In-Reply-To: <33905.rc161589782@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev> <33905.rc161589782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905#discussion_r161684671
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -47,6 +63,80 @@ in
>          '';
>      };
> 
> +    security.sudo.extraRules = mkOption {
> +      description = ''
> +        Define specifc rules to be in the <filename>sudoers</filename> file.
> +      '';
> +      default = [];

Also has a minor typo (`specifc`)
