From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document likely breakage when people update the kernel.
Date: Sun, 02 Nov 2014 17:26:46 +0000
Message-ID: <4759.c61415130@nixpkgs.nixlore.dev>
In-Reply-To: <4759@nixpkgs.nixlore.dev>
References: <4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61415130
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to get one data point on this delay, I checked the grsecurity delay
for the latest kernel.

3.17.2:  30-Oct-2014 16:50
grsecurity-3.0-3.17.2-201410312213.patch
https://grsecurity.net/test/grsecurity-3.0-3.17.2-201410312213.patch
10/31/14 22:14 [image: Subscribe to the test patch feed]
https://grsecurity.net/testing_rss.php

So there is 1 day and 5 hours between the releases.  I might be confused
about time zones though.

I can see that it might make sense to update the kernel immediately when
there is a security issue, but I have not checked the update delay in
nixpkgs vs grsecurity.

Alexander

On Sat, Nov 1, 2014 at 9:12 PM, Alexander Kjeldaas ak@formalprivacy.com
wrote:

> Maybe that is an issue,  but I have always found that the patch is
> available when I unbreak the grsec kernel. I am guessing we're talking
> hours or a day before it is released.
> 
> But a separate derivation solves this so why not.
> On Nov 1, 2014 8:10 PM, "lethalman" notifications@github.com wrote:
> 
> > @alexanderkjeldaas https://github.com/alexanderkjeldaas that's why I
> > suggested to let grsec use a specific kernel derivation, and let the other
> > kernels be updated indipendently.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/4759#issuecomment-61379446.
