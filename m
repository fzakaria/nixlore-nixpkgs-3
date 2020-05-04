From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prosody: add MUC extraConfig + fixes
Date: Mon, 04 May 2020 09:46:56 +0000
Message-ID: <86649.rc419322685@nixpkgs.nixlore.dev>
In-Reply-To: <86649.rc419167126@nixpkgs.nixlore.dev>
References: <86649@nixpkgs.nixlore.dev> <86649.rc419167126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86649#discussion_r419322685
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -792,6 +797,8 @@ in
>  
>        https_ports = ${toLua cfg.httpsPorts}
>  
> +      ${ cfg.extraConfig }

Thanks for the explanation, and adding it to the commit message as well. This is much better :+1:
