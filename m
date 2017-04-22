From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: Add `hpack` to configure phase
Date: Sat, 22 Apr 2017 16:58:11 +0000
Message-ID: <25010.c296386797@nixpkgs.nixlore.dev>
In-Reply-To: <25010@nixpkgs.nixlore.dev>
References: <25010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25010#issuecomment-296386797
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding a combinator function

So you mean something like `withHpack` in `lib.nix`? It could also be a `generic.nix` flag `useHpack`, but we already have way too many options in there for my taste.
