From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild should use nix.* options when building nixpkgs
Date: Thu, 21 Apr 2022 18:40:50 +0000
Message-ID: <8160.c1105624587@nixpkgs.nixlore.dev>
In-Reply-To: <8160@nixpkgs.nixlore.dev>
References: <8160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8160#issuecomment-1105624587
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still a problem. It's a minor problem but still annoying. In fact, it is two problems:
> 
>     1. You can make an invalid Nix config and it won't be detected. Major usability problem.

the config is now validated

https://github.com/NixOS/nixpkgs/blob/bfb6f709c032169ea6fa20e2c4c8741a06d5e018/nixos/modules/services/misc/nix-daemon.nix#L67-L77
