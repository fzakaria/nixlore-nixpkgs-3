From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a command_not_found_handler for zsh
Date: Thu, 03 Mar 2016 23:35:11 +0000
Message-ID: <13608.c192021323@nixpkgs.nixlore.dev>
In-Reply-To: <13608@nixpkgs.nixlore.dev>
References: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608#issuecomment-192021323
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
zsh 467 # nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable-small/nixos-16.09pre77948.c23874d//nixexprs.tar.xz’...
downloading ‘https://nixos.org/releases/nixos/unstable-small/nixos-16.09pre77948.c23874d//nixexprs.tar.xz’... [6688/7018 KiB, 2146.4 KiB/s]
unpacking channels...
created 2 symlinks in user environment
[Thu 16/03/03 23:33 UTC][pts/0][x86_64/linux-gnu/4.5.0-rc5][5.2]
<root@nixus:~>
zsh 468 # realpath /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite
/nix/store/nfslyznq09jpyhk86ldaq1437fss50xc-nixos-16.09pre77948.c23874d/nixos/programs.sqlite
```
Not sure whom to ping for this for more insight... @edolstra ?
