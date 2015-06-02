From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 13:03:52 +0000
Message-ID: <8129.c107947018@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-107947018
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could help, maybe. There was a problem with 7.8 (see https://github.com/haskell/cabal/issues/1740) and cpphs was suggested so maybe we can do that here too though ultimately the fix went into cabal. But it might not even be that so I don't know, someone with OSX should do some testing.
