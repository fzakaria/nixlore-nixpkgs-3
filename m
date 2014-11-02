From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package sbv not recognized by ghc and ghci
Date: Sun, 02 Nov 2014 18:32:06 +0000
Message-ID: <4652.c61417625@nixpkgs.nixlore.dev>
In-Reply-To: <4652@nixpkgs.nixlore.dev>
References: <4652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4652#issuecomment-61417625
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, problem solved, with the (much appreciated) help of @bennofs on nixos irc channel. Essentially, the problem was the fact that [this output of `ghc-pkg list`](http://lpaste.net/113646) contained two package sets. So, this wasn't a problem related with nix (sorry!). A `rm -r ~/.ghc` command solves the problem. You can close this, thank you for your help.
