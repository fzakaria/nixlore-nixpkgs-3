From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc cross-compilation and ghc-musl: notes, issues encountered, progress
Date: Tue, 08 May 2018 09:39:44 +0000
Message-ID: <37522.c387345583@nixpkgs.nixlore.dev>
In-Reply-To: <37522@nixpkgs.nixlore.dev>
References: <37522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37522#issuecomment-387345583
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `nix-build -A ghc --arg localSystem '{config="x86_64-unknown-linux-musl";}'` but it's blocked on https://ghc.haskell.org/trac/ghc/ticket/13958?cnum_edit=1#comment:1
