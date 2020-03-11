From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hnix doesn't build on nixos-unstable
Date: Wed, 11 Mar 2020 10:29:05 +0000
Message-ID: <82233.c597555657@nixpkgs.nixlore.dev>
In-Reply-To: <82233@nixpkgs.nixlore.dev>
References: <82233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82233#issuecomment-597555657
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At latest zurihac, I tried to take a look getting this into stackage with @sboehler - see https://github.com/haskell-nix/hnix/issues/494 and https://github.com/haskell-nix/hnix/pull/504.

TLDR: we need to get a pure haskell hashing library into stackage first, as cryptonite is a no-no (due to GHCJS).
