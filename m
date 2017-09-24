From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim module: allow to set global vimrc
Date: Sun, 24 Sep 2017 09:41:59 +0000
Message-ID: <28925.c331698843@nixpkgs.nixlore.dev>
In-Reply-To: <28925@nixpkgs.nixlore.dev>
References: <28925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28925#issuecomment-331698843
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `programs.vim.enable = true;` to my configuration.nix.
I get the following error:

```
sudo nixos-rebuild switch
error: attempt to call something which is not a function but a set, at /home/joerg/git/nixpkgs/nixos/modules/programs/vim.nix:31:12
(use ‘--show-trace’ to show detailed location information)
building Nix...
error: attempt to call something which is not a function but a set, at /home/joerg/git/nixpkgs/nixos/modules/programs/vim.nix:31:12
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
error: attempt to call something which is not a function but a set, at /home/joerg/git/nixpkgs/nixos/modules/programs/vim.nix:31:12
(use ‘--show-trace’ to show detailed location information)
```
