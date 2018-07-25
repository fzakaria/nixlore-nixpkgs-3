From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Wed, 25 Jul 2018 00:36:44 +0000
Message-ID: <43849.c407595333@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-407595333
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what the specific issue here is you are referring too? a) it seems the only issue is wired-in package weirdness; there is no intentional mixing of Cabal versions b) setup dependencies are not propagated.
