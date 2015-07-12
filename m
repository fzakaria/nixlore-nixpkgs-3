From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal doesn't build on GHCJS (related to nodejs, libuv)
Date: Sun, 12 Jul 2015 20:32:46 +0000
Message-ID: <8781.c120759762@nixpkgs.nixlore.dev>
In-Reply-To: <8781@nixpkgs.nixlore.dev>
References: <8781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8781#issuecomment-120759762
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. Updating `nodejs`'s dependency on `libuv` did the trick. Everything built just fine.  See pull-request https://github.com/NixOS/nixpkgs/issues/8787
