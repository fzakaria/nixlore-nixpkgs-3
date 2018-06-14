From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc cross-compilation and ghc-musl: notes, issues encountered, progress
Date: Thu, 14 Jun 2018 20:22:57 +0000
Message-ID: <37522.c397426381@nixpkgs.nixlore.dev>
In-Reply-To: <37522@nixpkgs.nixlore.dev>
References: <37522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37522#issuecomment-397426381
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely keep working on this -- based on this, I now managed to build a Haskell package with lots of dependencies (`stack`) fully statically: https://github.com/nh2/static-haskell-nix
