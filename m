From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lens-4.12.3 broken using ghc-7.10.3
Date: Wed, 23 Mar 2016 17:31:17 +0000
Message-ID: <14162.c200455441@nixpkgs.nixlore.dev>
In-Reply-To: <14162@nixpkgs.nixlore.dev>
References: <14162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14162#issuecomment-200455441
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, shouldn't it have compiled at some point?

No, why would you assume that? I'm sure that it compiles fine in some our 80+ Haskell package sets, but apparently it doesn't compile with GHC 7.10.3. Unless there is reason to believe that this failure is specific to Nix, I don't believe that we are the right people to report this issue to. Rather, you should probably report it upstream.
