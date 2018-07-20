From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Fri, 20 Jul 2018 16:21:11 +0000
Message-ID: <43679.c406651175@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406651175
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK.  Firefox opened it for me (but Vim shows unprintable gobbledygook).

Oh, you're right. Weird. I don't know which black magic is involved here (right click -> save page on firefox works and vim opens that).

> Anyway, everything looks fin, until the Illegal instruction.
> I guess the only way forward is to 
> 1) find the platform where this happens
> 2) instead of running "make check", run:
>    make QuickTest
>    gbb ./QuickTest
> 3) run it (with no args), and the do a backtrace from the Illegal instruction.

Looks like we can't do anything until someone can reproduce that error.

Maybe the gmp maintainers have an idea @peti @vrthra?

> Like I said, in principle, this should not be an NTL issue.
> But...never say never, as they say...

Thanks for helping trouble shoot it anyway :)
