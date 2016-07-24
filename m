From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 19:25:06 +0000
Message-ID: <17170.c234796682@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234796682
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Nix ignorance shows :), so when you do [--pure](http://nixos.org/nix/manual/#sec-nix-env), I assumed you get a new environment with no environmental variables such as those set on `.bashrc`. So, if there was a difference between `nix-env -iA nixos.dtach` and `nix-env --pure`, then I would suspect some environment variable causing it. Since it does not seem to have an impact, perhaps not. And seems I am wrong. `.bashrc` is still sourced in --pure
