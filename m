From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Thu, 26 Mar 2020 14:18:21 +0000
Message-ID: <80355.c604456957@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-604456957
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't affect linux nor darwin, so it's safe to merge into master. In current state it can't make aarch64 worse.
