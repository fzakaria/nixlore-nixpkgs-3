From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sun, 06 Sep 2020 11:26:46 +0000
Message-ID: <86699.c687762753@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-687762753
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

contrast https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-687672651 with running:
`pkgs/misc/vim-plugins/update.py`.
Even knowing the steps, I doubt its 60 seconds, and finding what to run is what takes time, understanding what parameters mean etc.
https://github.com/NixOS/cabal2nix/pull/461 is a step in a good direction. I just want to confirm that we are all ok to have a script run from within nixpkgs to ease discoverability (and also because it's a guarantee it works without extra-knowledge).
