From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 08:38:03 +0000
Message-ID: <5099.c64164470@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64164470
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, note that this issue is not specific to Nix -- the `distributive` build you've run would fail the same way with cabal sandboxes. I guess many Haskell package authors out there just don't realize that these problems exist because they (a) ignore the "This package indirectly depends on multiple versions ..." warning and (b) they usually don't build/run the test suite.
