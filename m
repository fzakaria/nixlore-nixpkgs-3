From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sat, 29 Aug 2015 07:40:14 +0000
Message-ID: <9044.c135954034@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-135954034
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it works on cygwin by chance too, simply because cygwin is using
the same find from findutils.

It is probably using whatever find happens to be in the path.

It might be enough to ensure, that find from findutils (the right find)
is in the path.

Vladimír Čunát notifications@github.com writes:

> Yeah, apparently. There was a discussion recently on the commit.
> It looks like we traded darwin for cygwin, but I believe
> darwin's find is what should get fixed (updated).
> 
> —
> Reply to this email directly or view it on GitHub.*
