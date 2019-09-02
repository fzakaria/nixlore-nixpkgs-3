From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Mon, 02 Sep 2019 04:50:12 +0000
Message-ID: <67761.c527000415@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-527000415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, at least in case of HIE, that's a lot of work, and work I can't do fully myself. In comparison maintaining a cabal-install < 3 is something I'm very familiar with and will probably not require much more than a bunch of Nix lines.

How about adding that old `cabal-install` version into your overlay next to HIE?
