From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 13:42:18 +0000
Message-ID: <34809.c364655416@nixpkgs.nixlore.dev>
In-Reply-To: <34809@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#issuecomment-364655416
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a comment in the neovim nix expression, that we can't do the checks as they need `pkgs.neovim` which would create a circular dependency. Is it the same with `checkInputs` or could I add `pkgs.neovim` there and activate the tests?
