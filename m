From: "cartazio" <cartazio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove -msse2 flag from haskell vector for current GHC head onwards
Date: Sun, 21 Apr 2019 19:19:44 +0000
Message-ID: <59291.c485275844@nixpkgs.nixlore.dev>
In-Reply-To: <59291@nixpkgs.nixlore.dev>
References: <59291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59291#issuecomment-485275844
X-GitHub-Login: cartazio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome.  It’s slated for 8.10 release https://gitlab.haskell.org/ghc/ghc/issues/8949

-Carter

________________________________
From: Thomas Tuegel <notifications@github.com>
Sent: Sunday, April 21, 2019 2:47 PM
To: NixOS/nixpkgs
Cc: Carter Tazio Schonwald; Author
Subject: Re: [NixOS/nixpkgs] remove -msse2 flag from haskell vector for current GHC head onwards (#59291)

We can probably proceed by moving that override into the compiler-specific overrides, so it would not be ported forward when GHC is released with that patch.

—
You are receiving this because you authored the thread.
Reply to this email directly, view it on GitHub<https://github.com/NixOS/nixpkgs/issues/59291#issuecomment-485273763>, or mute the thread<https://github.com/notifications/unsubscribe-auth/AAABBQSGLJGURXKUIHCX633PRSZF3ANCNFSM4HFCHJSA>.
