From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Sat, 02 Jul 2016 19:53:16 +0000
Message-ID: <15995.c230119019@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-230119019
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh  I am confused. If the `nix stack` integration only serves for `stack` to find the system dependencies, does it mean that it is not possible to work with `stack` without the nix integration (I mean `stack --nix`) on nixos ?

Given that even on `master` I can only get <= `lts-5.9` when I use `--nix`, it looks like currently `stack` and `nixos` don't do along together very much.

I am probably missing something obvious (I hope @peti will forgive my ignorance given the state of the documentation for everything nix related nowadays ;-)
