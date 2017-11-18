From: "pierrechevalier83" <pierrechevalier83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: Create package zsh-powerlevel9k
Date: Sat, 18 Nov 2017 20:28:13 +0000
Message-ID: <31795.rc151846401@nixpkgs.nixlore.dev>
In-Reply-To: <31795.rc151845699@nixpkgs.nixlore.dev>
References: <31795@nixpkgs.nixlore.dev> <31795.rc151845699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31795#discussion_r151846401
X-GitHub-Login: pierrechevalier83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -89,8 +89,8 @@ in
>          description = ''
>            Enable zsh-autosuggestions
>          '';
> +        type = types.bool;

Thanks for the review, Mic92. I've just done that.
