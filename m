From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add configuration params for oh-my-zsh
Date: Sun, 23 Apr 2017 11:12:53 +0000
Message-ID: <25140.rc112831164@nixpkgs.nixlore.dev>
In-Reply-To: <25140.patch.4d78fa5c4dc7@nixpkgs.nixlore.dev>
References: <25140@nixpkgs.nixlore.dev> <25140.patch.4d78fa5c4dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140#discussion_r112831164
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -143,6 +174,26 @@ in
>  
>          ${cfge.interactiveShellInit}
>  
> +        ${optionalString (cfg.enableOhMyZsh)

In an external module this would be then moved to: programs.zsh.interactiveShellInit
