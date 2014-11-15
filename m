From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Optional tor static builds
Date: Sat, 15 Nov 2014 12:56:05 +0000
Message-ID: <4699.c63171394@nixpkgs.nixlore.dev>
In-Reply-To: <4699@nixpkgs.nixlore.dev>
References: <4699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-63171394
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it is mass rebuild, I must have done something wrong. I would still
rather have an adapter then this commits anyway.
On Nov 15, 2014 1:29 PM, "Michael Raskin" notifications@github.com wrote:

> > Specifically this commit is not mass-rebuild change, it only adds
> > optional static builds to some packages.
> 
> I wonder what Travis wante to do then…
> 
> > I would also like to have stdenv adapter that enables static builds. The
> > problem for some packages is that you have to add some additional flags to
> > make static builds actually work, so somehow I should be able to check if
> > build is static.
> 
> Maybe we should add stdenv.isStatic in the adapter.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4699#issuecomment-63170644.
