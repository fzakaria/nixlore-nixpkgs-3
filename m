From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: wrap to put binutils and ghc into scope
Date: Tue, 28 Apr 2020 10:48:37 +0000
Message-ID: <85136.c620530729@nixpkgs.nixlore.dev>
In-Reply-To: <85136@nixpkgs.nixlore.dev>
References: <85136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85136#issuecomment-620530729
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does cabal-install need 'ar'?
> 
> Yes indeed, see the original issue (#55995).

So what happens if I install `cabal-install` on a openSUSE Tumbleweed Linux and Tumbleweed provides binutils, gcc, and ghc? (This is not a theoretical question, this is what I'm actually doing right now.)

I don't know ... I'm not convinced that wrapping `cabal-install` *at all* is appropriate.
