From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 11:12:58 +0000
Message-ID: <56338.c466972624@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-466972624
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason why I added https://github.com/junegunn/vim-plug as a backend was that I was unable to make https://github.com/fatih/vim-go work in `neovim` via neither the native vim packages nor VAM when migrating my config to Nix(see https://github.com/NixOS/nixpkgs/pull/46751#issue-215833179). `vim-plug` just worked.
That's why I'm forced to do this: https://github.com/rvolosatovs/infrastructure/blob/2f396c7f41c0b8e16aedcce417bec5017b76c4d7/nixpkgs/neovim/default.nix#L10-L48
