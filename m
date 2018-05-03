From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 21:05:03 +0000
Message-ID: <39927.c386436346@nixpkgs.nixlore.dev>
In-Reply-To: <39927@nixpkgs.nixlore.dev>
References: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927#issuecomment-386436346
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact of the matter is - getting stuff upstreamed is rather a big deal unfortunately. Many projects have questionable policies and individuals in-place to make this process bumpy to the point of it being irritating and ultimately not worth the effort.

This qt48 pkg is an excellent example - why was this particular patch not accepted upstream? If we start digging, we'll find some very convincing reason, at least in the eyes of the project maintainers and we still won't be able to exert our will upon the situation.

We're dealing with the real world here, why inconvenience ourselves with yet another non-resolvable issue in the long term.

For myself, I resolved it with an overlay so far, but it would have been a lot more preferable not to encounter it in the first place.

Having "in-house" patches seems to be the logical solution.

Also, how is this not nix specific, if it is included in the pkgbuild? If this patch wasn't required, I imagine it would not have been included, the name of the patch suggests that it originally was developed for kubuntu variant of debian. It is being included here in nixpkgs, hence it is nix specific and merits being included in the repo.

Just my couple of cents... I could also be spectacularly mistaken...
