From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.zsh.syntax-highlighting: support custom highlighting patterns
Date: Mon, 01 May 2017 18:41:55 +0000
Message-ID: <25323.rc114174492@nixpkgs.nixlore.dev>
In-Reply-To: <25323.patch.f6e612bb8f75@nixpkgs.nixlore.dev>
References: <25323@nixpkgs.nixlore.dev> <25323.patch.f6e612bb8f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25323#discussion_r114174492
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix b/nixos/modules/programs/zsh/zsh-syntax-highlighting.nix
> @@ -36,6 +36,18 @@ in
>              https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters.md
>            '';
>          };
> +
> +        patterns = mkOption {
> +          default = [];
> +          type = types.listOf(types.listOf(types.string));

can you add an example here
