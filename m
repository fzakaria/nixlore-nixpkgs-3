From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Wed, 29 Jan 2020 21:35:35 +0000
Message-ID: <77989.c579970819@nixpkgs.nixlore.dev>
In-Reply-To: <77989@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#issuecomment-579970819
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm for sure not the resident expert on these things in this particular PR, but when it comes to 20.03 it seems to shaping up like a lot of package removals.
> 
> Yeah, I've noticed the gcc removals, so I suppose llvm is fair game to remove too.
> 
> > Also noted that this PR could use some throws in aliases.nix to point that the packages have been removed (and to use newer versions).
> 
> We probably need a "removals.nix" or similar. At least originally aliases were only supposed to be things that had an obvious replacement. But I do like the idea of a warning that will also tell you the last release of NixOS that included that attr.

:rofl: I actually discussed a `removed.nix` in #nixos-dev and took notes of it
* https://gist.github.com/worldofpeace/4c8b238241ae6c79adce1707cddf0544

I should really open an issue..
