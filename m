From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Wed, 22 Oct 2014 20:52:11 +0000
Message-ID: <1424.c60153296@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60153296
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c an option would be to rewrite the bash references in glibc to the
interactive bash... Closing the loop.

Wout.
(on phone, sorry for brevity)
On Oct 22, 2014 10:48 PM, "Michael Raskin" notifications@github.com wrote:

> Completely-non-sh sh in PATH is less likely than incompatible $SHELL, I
> hope.
> 
> @lethalman https://github.com/lethalman I guess some people argue for
> being able to GC the input bash after glibc build.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60152741.
