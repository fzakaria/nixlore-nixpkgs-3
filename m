From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: Add pkcs11 support for ssh agent
Date: Wed, 14 Nov 2018 12:07:00 +0000
Message-ID: <49755.rc233420324@nixpkgs.nixlore.dev>
In-Reply-To: <49755.rc233419536@nixpkgs.nixlore.dev>
References: <49755@nixpkgs.nixlore.dev> <49755.rc233419536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49755#discussion_r233420324
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -84,6 +84,21 @@ in
>          '';
>        };
>  
> +
> +      agentPkcs11Whitelist = mkOption {

It would be nice to add an usage example you have in your description above also in the module description.
