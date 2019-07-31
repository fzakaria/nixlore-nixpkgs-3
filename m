From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Wed, 31 Jul 2019 08:13:06 +0000
Message-ID: <65475.c516746180@nixpkgs.nixlore.dev>
In-Reply-To: <65475@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#issuecomment-516746180
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Too bad I missed that.. Proposing changes now seems more complicated. @worldofpeace , perhaps you could help me with some of the concerns I'm having?
> 
> It seems that he was concerned with having only the `sq` tool installed and not the rest of the package - he didn't use `make install` as the `installPhase`. This means it doesn't include all of the ffi libraries and the zsh and bash completion which are added to the appropriate paths thanks to upstream's `Makefile`.
> 
> I honestly think my expression is much superior. Additionally, I don't see a reason to use the `-tool` suffix at all.. I can open a new PR to make that expression similar to mine but I also wish to change the name, both the `pname` and at `pkgs/top-level/all-packages.nix`. Would that confuse anyone? Perhaps it'll be enough just to @mention him and so he could share his opinion on the matter?

All these changes would be acceptable. As long as you ping **them** @minijackson since they're the maintainer.
