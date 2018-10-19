From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable -O2 for haskell packages by default
Date: Fri, 19 Oct 2018 08:42:28 +0000
Message-ID: <45579.c431290293@nixpkgs.nixlore.dev>
In-Reply-To: <45579@nixpkgs.nixlore.dev>
References: <45579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45579#issuecomment-431290293
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good, usually compilers default to no optimizations, as @nh2 said. I was confusing to me that GHC defaults to `-O0`, while Cabal defaults to `-O1`. Anyway, nothing to fix in nixpkgs.
