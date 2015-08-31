From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Make GCC 5.x the default
Date: Mon, 31 Aug 2015 19:06:57 +0000
Message-ID: <8729.c136470033@nixpkgs.nixlore.dev>
In-Reply-To: <8729@nixpkgs.nixlore.dev>
References: <8729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136470033
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't imagine there will be more than a handful of cases like this, we
should do a test run and see what we get out of it. The only special cases
I've had to make so far were syslinux, which isn't c++, and v8 which
doesn't expose an interface that uses these c++ classes.

On Mon, Aug 31, 2015, 10:37 Eelco Dolstra notifications@github.com wrote:

> @wkennington https://github.com/wkennington No, it's also an issue in
> Nix. For instance, if you link together libraries compiled with GCC 4 and
> with GCC 5.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8729#issuecomment-136438838.
