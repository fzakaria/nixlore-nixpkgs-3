From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Wed, 04 Dec 2019 03:26:23 +0000
Message-ID: <56338.c561459847@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-561459847
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do [a lot](https://github.com/timokau/dotfiles/blob/8665b2f4f93057ac1a6f89d2fa13bc3faa821788/home/neovim.nix#L64) with nix, so something as powerful as vim-plug is not really needed for plugin management with nix.

I under stand this, but it is far more work than it takes to use vim-plug outside of nix. Isn't the entire point of using plugins to not re-invent the wheel? I'm sure vim-sensible is popular for a reason.

> Because in the end plugins are let rtp+= ... and that's it (in theory). 

I believe neovim is a bit more than this due rplugin. If a decision like this is going to be made, both neovim & vim should be supported.
