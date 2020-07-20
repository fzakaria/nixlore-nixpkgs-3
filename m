From: "hydn10" <hydn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Mon, 20 Jul 2020 17:45:31 +0000
Message-ID: <54585.c661235574@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-661235574
X-GitHub-Login: hydn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very inexperienced in all this, so maybe i mixing things up, but isn't HOME already being set to a temp dir [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix#L107)?
[This is the commit](https://github.com/NixOS/nixpkgs/commit/588ca6e31077e3b7e691a57a948e77909d2efa18) that adds the line, from some months ago.

I was having the same problem you were mentioning with `nvim-lsp`, but I am on branch `nixos-20.03` where this commit is not applied.
