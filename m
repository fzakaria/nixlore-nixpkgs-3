From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Mon, 15 Dec 2014 18:17:05 +0000
Message-ID: <5335.c67038866@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-67038866
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's wrong with including libnss and libresolv in bootstrap-tools?
On Dec 15, 2014 5:33 PM, "Richard Wallace" notifications@github.com wrote:

> I would like to do that, but that was just to show how to reproduce the
> problem. My root issue is that I need a nixpkgs that can be used on both
> Linux and OS X. Unfortunately, NixOS/nixpkgs master fails to build on OS X
> with XCode 6. So I was hoping that the joelteon/nixpkgs fork might be a
> solution. But that fork doesn't have binary caches for Linux, so I have to
> build them myself. And that's when I ran into this problem, tested it out
> with NixOS/nixpkgs, and found it has the same problem.
> 
> On Mon, Dec 15, 2014 at 6:36 AM, Eelco Dolstra notifications@github.com
> wrote:
> 
> > Of course, you can also build without --option use-binary-caches false
> > :-)
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66994443.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-67021845.
