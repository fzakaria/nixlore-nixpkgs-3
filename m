From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS available first-class in NixPkgs
Date: Thu, 07 Dec 2017 00:38:41 +0000
Message-ID: <32354.c349822618@nixpkgs.nixlore.dev>
In-Reply-To: <32354@nixpkgs.nixlore.dev>
References: <32354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32354#issuecomment-349822618
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I would love to see more "special" functions like `eval-config.nix` exported via `pkgs` or `lib`. I end up importing them via `<nixpkgs/...>` quite a bit in my own configs, and that has the problem of being tied to `NIX_PATH` when I'm trying to move everything to a project-wide "pinned" Nixpkgs.
