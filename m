From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update Haskell package set to LTS 15.8 (plus other fixes)
Date: Fri, 17 Apr 2020 13:46:47 +0000
Message-ID: <85178.c615253375@nixpkgs.nixlore.dev>
In-Reply-To: <85178@nixpkgs.nixlore.dev>
References: <85178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85178#issuecomment-615253375
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like that dependency is behind a flag, which is maybe why cabal2nix isn't picking it up.

@cdepillabout Thanks! And it looks like the logic is changing again: https://github.com/shayne-fletcher/ghc-lib-parser-ex/pull/42

I've asked in https://github.com/shayne-fletcher/ghc-lib-parser-ex/pull/42#issuecomment-615254516.
