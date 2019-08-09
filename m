From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 09 Aug 2019 15:27:40 +0000
Message-ID: <43795.c519961975@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-519961975
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Just so I understand this correctly: now that `Cabal-3` has this support it should be possible to begin porting the functionality in your static Haskell Nix project over here?

Or would we want to wait until GHC 8.8 is released, so that the version of Cabal shipped with GHC would have this support built in?
