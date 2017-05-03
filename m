From: "samotarnik" <samotarnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Wed, 03 May 2017 09:04:41 +0000
Message-ID: <21851.c298858500@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-298858500
X-GitHub-Login: samotarnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds i still have this problem, after updating my nix config with [this fix](https://github.com/NixOS/nixpkgs/issues/24172). my system info:
```
$ nix-env --version
nix-env (Nix) 1.11.5
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```
and my [current configuration](https://github.com/samotarnik/dotfiles/tree/master/nixos).
any ideas?
