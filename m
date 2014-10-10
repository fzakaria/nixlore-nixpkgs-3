From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 17:17:47 +0000
Message-ID: <4455.c58686549@nixpkgs.nixlore.dev>
In-Reply-To: <4455@nixpkgs.nixlore.dev>
References: <4455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4455#issuecomment-58686549
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So as far as I understand it, Haste is roughly a GHC frontend which compiles to Javascript. The aim seems to be to work on most Haskell packages on Hackage---at least in theory.
That was my motivation to re-use the current infrastructure of GHC and to hook into the existing set of Haskell packages. But of course that can be changed.

What about the changes made in top-level/haskell-defaults.nix and top-level/haskell-packages.nix? @peti, is that something that you would be fine with? That is more or less what I took from @ryantrinkle's work on the integration of GHCJS.
