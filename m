From: "sboosali" <sboosali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cuda cannot find cuda headers.
Date: Thu, 28 Dec 2017 23:54:36 +0000
Message-ID: <6562.c354376372@nixpkgs.nixlore.dev>
In-Reply-To: <6562@nixpkgs.nixlore.dev>
References: <6562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6562#issuecomment-354376372
X-GitHub-Login: sboosali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw, can nixpkgs automatically create the right nix file for a package if its cabal file (via cabal2nix?) lists the c libs? If this is still being worked around manually, I can file a ticket. 

I glanced at

http://hackage.haskell.org/package/cuda-0.9.0.0/src/cuda.cabal

And it doesn't seem to mention any cuda Libraries / headers.
