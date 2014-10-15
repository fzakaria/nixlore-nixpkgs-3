From: "bflyblue" <bflyblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent Haskell updates broke several packages
Date: Wed, 15 Oct 2014 16:12:59 +0000
Message-ID: <4533.c59231775@nixpkgs.nixlore.dev>
In-Reply-To: <4533@nixpkgs.nixlore.dev>
References: <4533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4533#issuecomment-59231775
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-mod 5.1.1.0 is broken for me, and I suspect some of the changes that were made in the new version will require a little work to get it to work in Nix. I'm following this up with the ghc-mod devs as well as some might be actual bugs. Could we possible roll back to 5.1.0.2 until then?
