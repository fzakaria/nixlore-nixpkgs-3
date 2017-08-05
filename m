From: "dcci" <dcci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider lld as linker on ELF (Linux)
Date: Sat, 05 Aug 2017 08:16:10 +0000
Message-ID: <27951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27951
X-GitHub-Login: dcci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

lld (http://lld.llvm.org/) seems to be "mature enough", these days.
With 5.0 release, it might make sense giving a shot as it's much much faster than `ld.bfd` (which is still the default on every Linux as far as I can tell) and reasonably faster than `ld.gold`.
ghc recently tried it with reasonable success 
https://www.reddit.com/r/haskell/comments/63y43y/liked_linking_3x_faster_with_gold_link_10x_faster/

I'll be happy to work on this (as I also work on lld/llvm) but first I want to know if it's something reasonable (& probably I'll need some guidance on how to actually implement/try this).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27951
