From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 23 Jul 2021 01:35:12 +0000
Message-ID: <43795.c885342599@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-885342599
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

* musl-based GHCs segfaulting is fully fixed.
* GHC 8.10 is now fully working, and the default.
* `stack2nix` now supports Stack 2 and current Stackage LTS, thanks to @qrilka.
* static-haskell-nix is back to `nixos-unstable` since https://github.com/nh2/static-haskell-nix/pull/107.

So static building is in pretty good shape again!

You can read a more detailed update on my OpenCollective backer page that sponsors the CI server:

https://opencollective.com/static-haskell-nix/updates/improvements-summer-2021-ghc-8-10-stack-2-current-lts-support
