From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sun, 03 Jul 2016 00:29:21 +0000
Message-ID: <15995.c230128677@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230128677
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, you need a working compiler in $PATH and the --nix flag just happens to provide one. If you use Nix to install a working compiler instead, however, then stack will work just fine without --nix.

Do you mean that given the original issue setting, if I try to build `terminfo` without the `--nix` flag, using a ghc compiler installed by nix, it is supposed to work ?

I have been trying a couple of times, but the only way for me to successfully build `terminfo` is with the `--nix` flag (ncurses and ghc have been installed by nix)
