From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 14:15:04 +0000
Message-ID: <9081.c127027662@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127027662
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for your help. I've raised an issue with Vultr, let's see what
else they can find out.

Most of these issues seem so mechanical to find, I'm surprised there is not
a tool that checks everything (DNS, routing, MTU path discovery, SSL
negociation, HTTP protocol, ...) and make a report that points to the most
likely error.

On Sun, 2 Aug 2015 at 13:11 Vladimír Čunát notifications@github.com wrote:

> It might be a location-dependent cloudfront problem. I found a report of a MTU
> problem https://forums.aws.amazon.com/thread.jspa?threadID=121976.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127020326.
