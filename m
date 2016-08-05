From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package Glob (0.7.10) not building on OS X
Date: Fri, 05 Aug 2016 16:54:31 +0000
Message-ID: <17520.c237903395@nixpkgs.nixlore.dev>
In-Reply-To: <17520@nixpkgs.nixlore.dev>
References: <17520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17520#issuecomment-237903395
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue on the Glob package: https://github.com/Deewiant/glob/issues/5

Here's Deewiant's (the package author) comment on it:

> Could be related to the recent [b61dabe](https://github.com/Deewiant/glob/commit/b61dabe27cc39fb164d20fd3abfe70b21699c6de) where Utils.hs was added explicitly to the list of modules in the test suite. I don't know why it's causing an issue for you though. I would guess it's a Nix-specific thing.
