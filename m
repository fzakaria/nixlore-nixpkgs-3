From: "choener" <choener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages two-step checkout and build workflow.
Date: Tue, 04 Sep 2018 22:57:50 +0000
Message-ID: <45864.c418544202@nixpkgs.nixlore.dev>
In-Reply-To: <45864@nixpkgs.nixlore.dev>
References: <45864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45864#issuecomment-418544202
X-GitHub-Login: choener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this overlay [haskell-dev](https://github.com/choener/overlay-haskell-dev) of mine is helpful? It provides the option to give directories that contain my local packages that are all dependent on each other, but not yet on hackage.

If you don't like having to use an overlay, you can just copy the function body into your default.nix (or wherever you like).

Note: I'm a n00b (only with double-0's) when it comes to Nix.
