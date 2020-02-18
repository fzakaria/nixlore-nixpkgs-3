From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Tue, 18 Feb 2020 07:12:33 +0000
Message-ID: <79870.c587314674@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-587314674
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr That one fails, but I'm not on Darwin so that's not a dependency of Neovim for me.

https://github.com/NixOS/nixpkgs/blob/9992702e4beac0230600a014073c91e315227d2d/pkgs/applications/editors/neovim/default.nix#L82-L84

Messy and strange indeed.

EDIT: I'm not entirely sure why a Darwin build would be trying to install .so files anyway…
