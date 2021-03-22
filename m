From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 16:05:55 +0000
Message-ID: <81490.c804189973@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804189973
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would certainly go for this change if after a successful nixos-rebuild switch, nixos gave feedback to the user on what ports are currently enabled.
> 
> nix-repl> config.networking.firewall.allowedTCPPorts
> [ 3000 ]
> 
> that way, your reminded what nix expressions are opening what and you audit your machine every time you rebuild ... neat huh?
> 
> ;-)

This makes you to overlook per-interface open ports though.
