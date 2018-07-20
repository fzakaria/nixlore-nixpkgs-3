From: "victorshoup" <victorshoup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Fri, 20 Jul 2018 16:01:26 +0000
Message-ID: <43679.c406645483@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406645483
X-GitHub-Login: victorshoup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  Firefox opened it for me (but Vim shows unprintable gobbledygook).

Anyway, everything looks fin, until the Illegal instruction.
I guess the only way forward is to
1) find the platform where this happens
2) instead of running "make check", run:
   make QuickTest
   gbb ./QuickTest
3) run it (with no args), and the do a backtrace from the Illegal instruction.

Like I said, in principle, this should not be an NTL issue.
But...never say never, as they say...

> On Jul 20, 2018, at 11:45 AM, Timo Kaufmann <notifications@github.com> wrote:
>
> That is a plain text file. It really shouldn't have the drv extension.
>
> At least for me, the browser just opens it. Otherwise you should be able to open it with any text editor.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
