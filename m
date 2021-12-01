From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Wed, 01 Dec 2021 23:05:27 +0000
Message-ID: <58121.c984138803@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-984138803
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thinking like Ryuuguin Seiya, the Overly Cautious Hero, how could we devise an intermediate phase?
> 
> I am thinking in something like that:
> 
>     * Start in GRUB;
> 
>     * Put an option "Boot refind" in GRUB menu
> 
> 
> This way, if refind does not boot, then it is just a matter of reboot the system and use the GRUB options.

@cstrahan does that https://github.com/cstrahan/nixos-config/blob/1ec7e813efdaf934014c191a7cdf021bc5f6cb79/configuration.nix#L84
