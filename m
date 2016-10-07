From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esqueleto: fix compilation with ghc-8.0.1
Date: Fri, 07 Oct 2016 15:32:35 +0000
Message-ID: <19331.c252284286@nixpkgs.nixlore.dev>
In-Reply-To: <19331@nixpkgs.nixlore.dev>
References: <19331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19331#issuecomment-252284286
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same type of fix is present for structured-haskell-mode.

We don't have any alternative there because `structured-haskell-mode` is outright broken with Emacs 25.x, which is the only version we have, so we need a git snapshot to have anything that's usable. `esqueleto`, on the other hand, compiles and works just fine with appropriate versions of persistent, which we _do_ have in Nixpkgs.
