From: "noahl" <noahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependency in groff
Date: Sun, 02 Dec 2012 22:31:45 +0000
Message-ID: <106.c10936448@nixpkgs.nixlore.dev>
In-Reply-To: <106@nixpkgs.nixlore.dev>
References: <106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106#issuecomment-10936448
X-GitHub-Login: noahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I did mean that it failed, but unfortunately I couldn't reproduce
this when I tried again just now. The issue may be gone. In any case, I
suppose you should close this bug.

Thanks,
Noah Lavine

On Tue, Nov 27, 2012 at 9:17 AM, Peter Simons notifications@github.comwrote:

> @noahl https://github.com/noahl, when you say that the builder
> "complained", do you mean that the build actually failed? Or did it just
> issue a warning? If at all possible, could you please provide a log of the
> exact build output?
> 
> I'm asking because the build of groff should succeed without having
> makenfo installed. The source tarball contains pre-compiled info files:
> 
> groff-1.20.1/doc/groff.info-2
> groff-1.20.1/doc/groff.info-1
> groff-1.20.1/doc/groff.info
> groff-1.20.1/doc/groff.info-3
> 
> When makeinfo isn't available, these files are just copied into place
> without being rebuilt. The build issuses a warning about this, but it will
> succeed anyway.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/106#issuecomment-10759277.
