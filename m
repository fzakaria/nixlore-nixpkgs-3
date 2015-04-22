From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 14:59:38 +0000
Message-ID: <7512.c95221969@nixpkgs.nixlore.dev>
In-Reply-To: <7512@nixpkgs.nixlore.dev>
References: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512#issuecomment-95221969
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `cabal2nix` with the `--shell` argument seems superior, IMHO. The output will be usable with `nix-shell`, and it's trivial to edit so that it works with `nix-build`, too.
