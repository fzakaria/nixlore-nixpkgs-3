From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: Add ghc-8.0 stage2 packages, update shims.
Date: Wed, 16 Nov 2016 17:01:45 +0000
Message-ID: <20442.c261005351@nixpkgs.nixlore.dev>
In-Reply-To: <20442@nixpkgs.nixlore.dev>
References: <20442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20442#issuecomment-261005351
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 ghcjs-boot provides its own Cabal (and booting "normally" with ghcjs-boot will provide it).

Any thoughts on having `haskell.compiler.ghcjs` provide the stage 2 packages? I'm not sure of the most idiomatic way of achieving this.
