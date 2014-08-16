From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal.mkDerivation: Use defaultMain if no Setup.{l,}hs exists.
Date: Sat, 16 Aug 2014 15:47:52 +0000
Message-ID: <3585.c52396641@nixpkgs.nixlore.dev>
In-Reply-To: <3585@nixpkgs.nixlore.dev>
References: <3585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3585#issuecomment-52396641
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simplified the patch a little in 1fd7c1c. It will go into master soon.

@jwiegley, I wish you hadn't pushed the patch to master already. Now people will end up rebulding all Haskell packages twice.
