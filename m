From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Wed, 28 Mar 2018 15:38:10 +0000
Message-ID: <37867.c376932429@nixpkgs.nixlore.dev>
In-Reply-To: <37867@nixpkgs.nixlore.dev>
References: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867#issuecomment-376932429
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build out of hydra because the patch URL is non-deterministic (oh, the irony). Clicking "Download Raw Diff" at https://phabricator.haskell.org/D4159 produces a URL every single time.
