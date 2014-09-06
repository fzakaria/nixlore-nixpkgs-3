From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Update to 7.8 and include Guile support.
Date: Sat, 06 Sep 2014 16:45:40 +0000
Message-ID: <3683.c54720100@nixpkgs.nixlore.dev>
In-Reply-To: <3683@nixpkgs.nixlore.dev>
References: <3683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3683#issuecomment-54720100
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guile (or Python) support in GDB means scripting features.  It does not mean support for debugging Guile (or Python).  That's why it does make sense as a default imo.

Are those 100+MiB just changes in GDB or do you count all of Guile as well?

On September 6, 2014 6:21:51 PM CEST, Aristid Breitkreuz notifications@github.com wrote:

> Gdb builds quickly enough, maybe 3 minutes or so.
> Am 06.09.2014 16:43 schrieb "Vladimír Čunát"
> notifications@github.com:
> 
> > Most people don't use gdb to debug guile stuff. Those understandably
> > do
> > not want those extra hundred megabytes. If you could avoid this
> > blowup...
> > 
> > Maybe it would be possible to avoid the double build by some kind of
> > multiple-output splitting. The build-time dependencies probably
> > wouldn't be
> > avoided, though.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/3683#issuecomment-54714130.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/3683#issuecomment-54717106
