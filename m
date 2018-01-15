From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sudo: define extra rules in Nix language
Date: Mon, 15 Jan 2018 18:28:22 +0000
Message-ID: <33905.rc161589782@nixpkgs.nixlore.dev>
In-Reply-To: <33905.patch.2ed7a7de16d8@nixpkgs.nixlore.dev>
References: <33905@nixpkgs.nixlore.dev> <33905.patch.2ed7a7de16d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33905#discussion_r161589782
X-GitHub-Login: Mic92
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

Can you add also an example here?
