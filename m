From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 16:48:49 +0000
Message-ID: <9368.c133072967@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133072967
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also jemalloc is the default malloc of freebsd, so I wonder if they would
then have similar issues.

On Thu, Aug 20, 2015, 09:48 William Kennington william@wkennington.com
wrote:

> Jemalloc is used on windows so I would argue that's unlikely, but it's
> possible they have a bunch of untested Unix only code.
> 
> On Thu, Aug 20, 2015, 09:44 Vladimír Čunát notifications@github.com
> wrote:
> 
> > It might be the jemalloc change – the FF docs advise to use very few
> > configure options in general to avoid problems, and less tested memory
> > allocator changes can well cause segfaults.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133072040.
