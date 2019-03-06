From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Wed, 06 Mar 2019 21:03:07 +0000
Message-ID: <49206.c470275375@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-470275375
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More and more this seems like a Cabal issue (which I thought we had fixed the duplication issue in).

I believed I had fixed at least one instance of this in `Cabal` with https://github.com/haskell/cabal/pull/5356/files, but maybe there is more.
