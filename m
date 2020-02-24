From: "tasn" <tasn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Mon, 24 Feb 2020 13:49:01 +0000
Message-ID: <76886.c590327875@nixpkgs.nixlore.dev>
In-Reply-To: <76886@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#issuecomment-590327875
X-GitHub-Login: tasn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hey, maintainer of etesync here.
> > I just noticed you are packaging "pyscrypt". That's fine, but just fyi, the package scrypt is faster (uses opensssl), so it's better to use that if possible. I'll take a look at changing the pypi package to depend on that by default and have pyscript as an alternative to avoid such confusing in the future.
> > Looking forward to seeing etesync-dav packaged.
> 
> @tasn thanks for the heads up!
> 
> I'm not a user of this package, so I'll defer to @Valodim as to what should be in it. But we can always improve the packaging later. I'm mostly concerned about usability and correctness.

Fair enough, it doesn't *really* matter, but it's just something I noticed. Great to see it merged. :)
