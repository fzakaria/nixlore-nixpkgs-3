From: "adithyaov" <adithyaov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Fri, 22 Nov 2019 12:25:22 +0000
Message-ID: <26754.c557513084@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-557513084
X-GitHub-Login: adithyaov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, you can write a (system) service yourself that happens to write stuff to $HOME. But you won't find a direct NixOS option to do that.

@bjornfor Could you please elaborate on this? Say I want to manage my neovim and all its config via nix expressions. The standard procedure to make a `stdenv.mkDerivation`? I can use my own build script to install my own package manager to manage plugins and then somehow symlink the init file to the proper path?

I haven't tried this yet. This probably will not work as described but something like this might? Please let me know your workflow with nix. Thank you.

@Mic92 https://github.com/Mic92/nixos-configuration/blob/master/.nixpkgs/config.nix#L20 This link is broken. Could you please update it?

PS: I'm not using NixOS but the nix package manager. I would like to completely port to NixOS once I get the hang of it!
