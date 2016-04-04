From: "hellertime" <hellertime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timerecurrence not building
Date: Mon, 04 Apr 2016 19:22:43 +0000
Message-ID: <11582.c205455642@nixpkgs.nixlore.dev>
In-Reply-To: <11582@nixpkgs.nixlore.dev>
References: <11582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11582#issuecomment-205455642
X-GitHub-Login: hellertime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still my responsibility but it's been a while :) I'll have a look at what's failing. Is there a specific build environment that I should be targeting here? 

Sent from my iPhone

> On Apr 4, 2016, at 6:06 AM, Peter Simons notifications@github.com wrote:
> 
> @charles-cooper, these build errors are a bug in the package that should be reported upstream and fixed upstream. We configure (almost) all of our Haskell builds with --enable-tests, and IMHO it's quite reasonable to expect that test code shipped as part of the distribution succeeds.
> 
> Cc: @hellertime, who maintains time-recurrence.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub
