From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.fzf-vim: automatically add fzfWrapper
Date: Wed, 07 Aug 2019 16:57:25 +0000
Message-ID: <52685.c519182538@nixpkgs.nixlore.dev>
In-Reply-To: <52685@nixpkgs.nixlore.dev>
References: <52685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52685#issuecomment-519182538
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't remember the details with the different plugin managers, but if this works for everyone (or at least doesn't break anything), we can merge. Can't believe it has been 8 months already, didn't seem that long ago.

Personally I've been using the original `symlinkJoin` approach in my [vim packages](https://github.com/timokau/dotfiles/blob/ec689329c269ebde9c9e3b12fdf3021b62a39120/home/neovim.nix#L337) based configuration and kind of forgot about it.
