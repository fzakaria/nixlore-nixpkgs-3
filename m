From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Sat, 31 Aug 2019 21:31:41 +0000
Message-ID: <67761.c526866624@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-526866624
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I wouldn't mind maintaining a `cabal-install < 3` in nixpkgs for now. I think it's reasonable to have such a version for a while since v3 has a bunch of backwards-incompatible changes and this is a very integral part of the Haskell ecosystem. If that's alright with you I'll push a commit for adding a `cabal-install < 3` to `extra-packages` and will then check the build status later.
