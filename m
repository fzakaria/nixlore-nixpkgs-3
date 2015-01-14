From: "jkozlowski" <jkozlowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Wed, 14 Jan 2015 19:43:13 +0000
Message-ID: <2689.c69978122@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-69978122
X-GitHub-Login: jkozlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this the other day: http://www.chrisjr.org/posts/2014/12/22/nix-osx-haskell/.

The initial install took ageeess (almost a day on my mac!) but now everything works. I don't know what's the difference, but I think it basically means I compile everything from source. Which is fine, because at least I get to try nix :)

So not sure if this is a sustainable solution, but it works for the time being.
