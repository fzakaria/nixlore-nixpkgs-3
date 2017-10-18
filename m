From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Wed, 18 Oct 2017 18:21:47 +0000
Message-ID: <30399.c337683008@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337683008
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the assumption is that (a) the user has a working installation of Nix that is, basically, capable of compiling non-trivial software and (b) the user has a broken $NIX_PATH.

Is that combination of circumstances very likely to occur?

I mean, I see how the scheme you've come up with *would* work in such a situation while others, that reference `<nixpkgs>`, would not. I'm just not sure whether the problem this scheme fixes actually exists.

I also find some of the text misleading, i.e saying that the use of `$NIX_PATH` would introduce "variability" that will make your builds less reproducible feels like a bit of a stretch.
