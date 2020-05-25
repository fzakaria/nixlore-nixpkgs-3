From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Mon, 25 May 2020 13:34:58 +0000
Message-ID: <86699.c633575801@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-633575801
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the PR is ready now, although the `update-cabal2nix-latest.sh` script isn't functional yet because cabal2nix cannot use remote archives yet (see https://github.com/NixOS/cabal2nix/pull/455), so it cannot update itself.
