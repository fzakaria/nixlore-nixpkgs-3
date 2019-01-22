From: "hvr" <hvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Tue, 22 Jan 2019 10:39:21 +0000
Message-ID: <53433.c456352589@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-456352589
X-GitHub-Login: hvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsenag fwiw, as can be seen at http://hackage.haskell.org/package/Cabal-2.2.0.1/dependencies it doesn't advertise compatibility with `containers-0.6.*` so it's not surprising you'd run into build-failures if you ignore the bounds there
