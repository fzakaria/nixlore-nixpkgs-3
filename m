From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Thu, 11 Apr 2019 08:51:12 +0000
Message-ID: <59297.c482027572@nixpkgs.nixlore.dev>
In-Reply-To: <59297@nixpkgs.nixlore.dev>
References: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297#issuecomment-482027572
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be linked to this GHC ticket: https://gitlab.haskell.org/ghc/ghc/issues/15524#note_193060

Just worth keeping on the radar that we should check whether we should revert this if that ticket gets fixed.
