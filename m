From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 14:32:54 +0000
Message-ID: <17170.c234780478@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234780478
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reproduced this issue on 
- System: 16.09pre87355.a18abd2 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre87355.a18abd2

With an xterm started on 125ffff (I started an xterm, then upgraded, than started nvim on a file in /tmp/ - crash).

I'm not sure anymore that this is xterm. Reproducing with an old xterm but new nvim (I guess nvim is 0.1.4 anyways and there wasn't an update of nvim in this commit range) makes me think about whether this is actually xterm or nvim.
