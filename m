From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sat, 14 Feb 2015 20:11:46 +0000
Message-ID: <6342.c74390056@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74390056
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please squash the "Use git source code (tarball segfaults)" commit. PRs with fixes on its own code is just noise :-)

Yes, it's intended noise at first to explain to maintainers the choice made
(git over the `stable` tarball which did not work :D)

And now, it's squashed.

> And in general, commits that touch specific packages should preferrably use a "pkgname: what" message format.

Done!

Thanks for the feedback!

Cheers,
