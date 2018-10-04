From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] tree-wide: /var/run -> /run [WIP]
Date: Thu, 04 Oct 2018 07:19:34 +0000
Message-ID: <47856.rc222559855@nixpkgs.nixlore.dev>
In-Reply-To: <47856.patch.b3b7531ac79c@nixpkgs.nixlore.dev>
References: <47856@nixpkgs.nixlore.dev> <47856.patch.b3b7531ac79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47856#discussion_r222559855
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -201,7 +201,7 @@ in
>  
>      environment.shells =
>        [ "/run/current-system/sw/bin/zsh"
> -        "/var/run/current-system/sw/bin/zsh"
> +        "/run/current-system/sw/bin/zsh"

same here.
