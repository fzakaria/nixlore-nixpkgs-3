From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Thu, 13 Dec 2018 18:53:47 +0000
Message-ID: <51918.rc241520654@nixpkgs.nixlore.dev>
In-Reply-To: <51918.patch.9d4bc7900334@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev> <51918.patch.9d4bc7900334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241520654
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -203,7 +203,7 @@ in
>  
>      environment.shells =
>        [ "/run/current-system/sw/bin/zsh"
> -        "/var/run/current-system/sw/bin/zsh"
> +        "/run/current-system/sw/bin/zsh"

```suggestion
```
