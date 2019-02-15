From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 15 Feb 2019 22:50:46 +0000
Message-ID: <55848.c464234690@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464234690
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course we could also adapt GHC to support linker scripts as I [mentioned](https://ghc.haskell.org/trac/ghc/ticket/16130#comment:9) in the GHC ticket...
