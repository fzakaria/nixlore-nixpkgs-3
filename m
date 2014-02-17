From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digestiveFunctors: Do not jailbreak
Date: Mon, 17 Feb 2014 15:52:52 +0000
Message-ID: <1762.c35295828@nixpkgs.nixlore.dev>
In-Reply-To: <1762@nixpkgs.nixlore.dev>
References: <1762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1762#issuecomment-35295828
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be harder for people to update, but I've put myself down as
> a maintainer and am willing to fix these breakages.

Well, when I try to commit an update that doesn't succeed because
digestive-functors won't compile, then _I_ am the one who has to worry
about it.

> There are also reasons why one might want this to break with newer
> versions of dependencies that still compile fine, due to type classes
> changing semantics.

Right, such an issue could theoretically exist. In five years of
managing Haskell packages in Nix I've never seen anything like that
actually happening, though.

I would really prefer to leave the jailbreak in place.
