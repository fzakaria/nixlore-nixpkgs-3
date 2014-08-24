From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: network-fancy
Date: Sun, 24 Aug 2014 10:46:04 +0000
Message-ID: <3754.c53187736@nixpkgs.nixlore.dev>
In-Reply-To: <3754@nixpkgs.nixlore.dev>
References: <3754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3754#issuecomment-53187736
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cabal package has a Setup.hs that tries to run tests by running the ghc command on tests.hs.  However, the package on Hackage doesn't include tests.hs, so this breaks.  I've filed https://github.com/taruti/network-fancy/issues/4 about it.
