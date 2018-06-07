From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] julia 0.7
Date: Thu, 07 Jun 2018 09:55:38 +0000
Message-ID: <41499.c395363447@nixpkgs.nixlore.dev>
In-Reply-To: <41499@nixpkgs.nixlore.dev>
References: <41499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41499#issuecomment-395363447
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure. Done and fixed hashes.

nix-env -f . -i julia # -> julia 0.6.2
nix-env -f . -i julia-0.7.0 # -> julia 0.7.0-alpha
nix-env -f . -i julia-git # -> julia 0.7.0-alpha.0

I'll re-build all of them on NixOS (will take a lot), If you can try again on mac+ubuntu we'll have a complete test and I could then squash everything
