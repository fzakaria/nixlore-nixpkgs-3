From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack2nix build broken
Date: Sun, 23 Jun 2019 22:51:38 +0000
Message-ID: <63691.c504794661@nixpkgs.nixlore.dev>
In-Reply-To: <63691@nixpkgs.nixlore.dev>
References: <63691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63691#issuecomment-504794661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://www.haskell.org/cabal/users-guide/nix-local-build-overview.html). I think these hashes in the ids (`hpack-0.31.2-9mfWe9b7OuEKAgy7XQoN5Q`) might come from the `new-build` stuff, similar to how in nix you have `/nix/store/<hash>`. Totally wild guess though, also our builder doesn't use new-build, so probably that's not it indeed.
