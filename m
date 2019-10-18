From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polysemy-plugin: Make plugin available to doctest
Date: Fri, 18 Oct 2019 00:18:59 +0000
Message-ID: <71164.c543421473@nixpkgs.nixlore.dev>
In-Reply-To: <71164@nixpkgs.nixlore.dev>
References: <71164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71164#issuecomment-543421473
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the best way for me to source the built package-db in the doctests of this package?

I'd say that the best way is to change `polysemy-plugin` to use something more reliable like `cabal-doctest`.  If the authors don't want to do that (some people don't), then just disabling the tests in nixpkgs is the easiest thing to do.
