From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle optional dependencies not available on the given (host) platform?
Date: Wed, 28 Feb 2018 18:17:32 +0000
Message-ID: <35906.c369332164@nixpkgs.nixlore.dev>
In-Reply-To: <35906@nixpkgs.nixlore.dev>
References: <35906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369332164
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy errrr not to bikeshed, but I must say I like my `optionalDep` helper better. I don't think `optionalFoo` scales elegantly. If we end up making an `optionalFoo` attribute for every Linux-only package a Darwin package could use on Linux, for example, that's a lot of extra bloat in `all-packages.nix`.

CC @NixOS/darwin-maintainers
