From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Sat, 18 Apr 2020 12:37:59 +0000
Message-ID: <84573.r395910347@nixpkgs.nixlore.dev>
In-Reply-To: <84573@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#pullrequestreview-395910347
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, this looks like it is almost ready to go.

The only thing left is to remove `darcs` from the broken packages list in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`, since this PR fixes it.
