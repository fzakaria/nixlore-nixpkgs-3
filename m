From: "rummik" <rummik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: do not set ZSH prompt to the 'walters' style
Date: Sat, 24 Aug 2019 18:30:48 +0000
Message-ID: <38535.c524571606@nixpkgs.nixlore.dev>
In-Reply-To: <38535@nixpkgs.nixlore.dev>
References: <38535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-524571606
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Yes, one of the first places I looked was `/etc/zshrc`.  I then had to figure out which NixOS option was causing this unexpected behavior to override it

Edit: I just don't think we should be forcing people to override a non-standard theme in order to restore expected behavior.  To my knowledge, no NixOS-supplied default theme of other shells set RPS1 -- and if they do, I would argue they should not be doing this either.

Edit: Additionally, I find it strange that anyone should have to argue to restore expected defaults, as opposed to arguing to diverge from expected defaults.
