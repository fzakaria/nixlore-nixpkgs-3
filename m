From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: add withLLVM
Date: Mon, 09 Mar 2015 10:18:30 +0000
Message-ID: <6713.c77828756@nixpkgs.nixlore.dev>
In-Reply-To: <6713@nixpkgs.nixlore.dev>
References: <6713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6713#issuecomment-77828756
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm worried about the fact that the appropriate LLVM version for each `ghc` is hidden somewhere inside the argument list of the `ghc` expression. We normally have that kind of version-specific know-how in `pkgs/development/haskell-modules/configuration-ghc-x.yz.nix`. It's confusing, IMHO, that LLVM stuff lives in an entirely different place.
