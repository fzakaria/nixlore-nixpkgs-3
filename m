From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.31.1 -> 2.32
Date: Fri, 22 Feb 2019 17:06:45 +0000
Message-ID: <55485.c466470610@nixpkgs.nixlore.dev>
In-Reply-To: <55485@nixpkgs.nixlore.dev>
References: <55485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55485#issuecomment-466470610
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's likely more appropriate, in terms of getting fixes somewhat
safely.

I'd expect when/if we move to 2.32 we'll really be moving to
2.32+patches or hopefully the 2.32 branch :).

Agreed moving to new versions often introduces problems,
must be done carefully with a need for more thorough testing
than pretty much any other package :).

Sounds like we should perhaps start looking at what things look
like using the branch for 2.31?

(I haven't looked closely, but until there's a feature we need
from 2.32 and 2.31 is getting fixes... that seems the way to go)

On Fri, 22 Feb 2019 02:24:54 -0800, Vladimír Čunát <notifications@github.com> wrote:
> Have you considered using [later 2.31 branch](https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;a=shortlog;h=refs/heads/binutils-2_31-branch)?  (no tarballs unfortunately)  It happened multiple times for us that fresh binutils caused lots of failures.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/55485#issuecomment-466349470Non-text part: text/html
