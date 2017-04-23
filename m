From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add more configuration options for zsh-syntax-highlighting
Date: Sun, 23 Apr 2017 17:28:30 +0000
Message-ID: <25153.rc112839962@nixpkgs.nixlore.dev>
In-Reply-To: <25153.patch.7763dc9bde6d@nixpkgs.nixlore.dev>
References: <25153@nixpkgs.nixlore.dev> <25153.patch.7763dc9bde6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25153#discussion_r112839962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -84,22 +84,13 @@ in
>          type = types.bool;
>        };
>  
> -      enableSyntaxHighlighting = mkOption {

Please add this deprecation in `./nixos/modules/rename.nix`
