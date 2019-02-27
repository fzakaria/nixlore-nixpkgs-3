From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.djinn fails to build
Date: Wed, 27 Feb 2019 16:45:27 +0000
Message-ID: <56024.c467938099@nixpkgs.nixlore.dev>
In-Reply-To: <56024@nixpkgs.nixlore.dev>
References: <56024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56024#issuecomment-467938099
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh I do not understand why I am receiving the error `[definition 3-entry 17]` when the 17th entry is `haskell.packages.ghc822` itself. When I remove the package (only including `haskell.packages.ghc822.ghc`) and try to rebuild (with collected garabage) I receive the following: [https://0x0.st/z-vn.txt](https://0x0.st/z-vn.txt).
