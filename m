From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-android
Date: Mon, 21 Sep 2015 03:24:03 +0000
Message-ID: <9973.c141867057@nixpkgs.nixlore.dev>
In-Reply-To: <9973@nixpkgs.nixlore.dev>
References: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973#issuecomment-141867057
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am thinking of ghcjs-like support by putting `configuration-ghc-android.nix` in `pkgs/development/haskell-modules`. Ideally, we can also provide binary files for haskell packages for android. I found that building ghc and haskell packages with ghc cross compiler and cabal for android is not very different from ordinary haskell build on linux. Hopefully, it would not take much effort.
