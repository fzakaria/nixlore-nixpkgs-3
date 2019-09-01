From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Sun, 01 Sep 2019 15:32:46 +0000
Message-ID: <67761.c526928712@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-526928712
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't mind maintaining a `cabal-install < 3` in nixpkgs for now.

I don't see much of a need for having `cabal 2.4.x` in Nixpkgs, to be honest. Instead of investing time into maintaining that obsolete tool, I'd much rather invest that time into fixing those programs that can't cope with the 3.x version.
