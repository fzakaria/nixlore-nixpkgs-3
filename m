From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sat, 14 Feb 2015 22:51:02 +0000
Message-ID: <6342.c74395480@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74395480
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please squash the "Use git source code (tarball segfaults)" commit. PRs with fixes on its own
> > code is just noise :-)
> 
> Yes, it's intended noise at first to explain to maintainers the choice made
> (git over the stable tarball which did not work :D)

Explaining choices is good idea.

But, IMHO, there is a difference between a (private) work-in-progress branch and a branch submitted for merging upstream. For the upstream project, it is more useful to see those explanations up front, instead of having them spread out in time and changing back and forth (possibly).

When you squash commits, you don't have to throw away good information such as "using git instead of tarball because tarball doesn't work". Just merge/edit the final commit message as you see fit.
