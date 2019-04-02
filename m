From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haskell-generic-builder: Add option to disable library-for-ghci
Date: Tue, 02 Apr 2019 08:20:29 +0000
Message-ID: <58743.c478894163@nixpkgs.nixlore.dev>
In-Reply-To: <58743@nixpkgs.nixlore.dev>
References: <58743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58743#issuecomment-478894163
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, thanks for the quick response.

> Have you actually tested whether compiling with `--disable-library-for-ghci` solves the doctest issue?

Sorry, I should have made this clear.  I have tested locally that compiling with `--disable-library-for-ghci` (or even just commenting out `--enabling-library-for-ghci`) solves the issue with `doctest`.

--------------------------------------------------------------------------------

Hmm, it looks like something strange happened with the history of this PR when you force-pushed the `haskell-updates` branch.  I can rebase this commit on top of the current `haskell-updates` branch if that helps.
