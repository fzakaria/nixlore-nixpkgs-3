From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for haskell ecosystem
Date: Thu, 27 Jul 2017 12:28:09 +0000
Message-ID: <4504.c318347552@nixpkgs.nixlore.dev>
In-Reply-To: <4504@nixpkgs.nixlore.dev>
References: <4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4504#issuecomment-318347552
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now separate `data` and `doc` outputs in master branch (#27196).

This should fix most of the closure size issues. cabal2nix still needs to be released to turn these flags on given packages have data.

There is an outstanding PR for `bin` output in #27209
