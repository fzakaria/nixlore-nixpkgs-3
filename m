From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Mon, 17 Feb 2020 21:13:24 +0000
Message-ID: <79870.c587160991@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-587160991
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ArdaXi could you try to build `luajit.pkgs.luv.libluv` as used there: https://github.com/NixOS/nixpkgs/blob/9992702e4beac0230600a014073c91e315227d2d/pkgs/applications/editors/neovim/default.nix#L47 (lua is overridden with luajit in all-packages.nix for neovim).
