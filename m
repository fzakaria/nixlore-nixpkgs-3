From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Sun, 10 Jul 2016 20:34:52 +0000
Message-ID: <13217.c231609436@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-231609436
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @DamienCassou, sorry for the delay :snail:.

I think it's very good, thanks!

One thing which is worrying me is the use of a separate `emacs.nix` file. I believe that a significant target audience of this chapter is existing Emacs users who are coming from Ubuntu (for example). For these users, creating and building `.nix` files, just to install emacs might be too much hassle. At least, this was my own experience -- making `.nix` files was a serious impediment for me (until I got organised, and became familiar with the syntax).

I think providing nix snippets suitable for copy&paste into `~/.nixpkgs/config.nix` or `/etc/nixos/configuration.nix` would be more palatable. What do you think?
