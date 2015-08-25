From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache service module: allow compression
Date: Tue, 25 Aug 2015 19:07:16 +0000
Message-ID: <9407.c134703973@nixpkgs.nixlore.dev>
In-Reply-To: <9407@nixpkgs.nixlore.dev>
References: <9407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9407#issuecomment-134703973
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, OTOH setting up compression is not trivial and this set of rules
seemed nice enough for general use.

It is optional, and you can always define your own rules.

Is there any rule in particular that you don't like or that should be
configurable?

On Tue, Aug 25, 2015, 10:33 Eelco Dolstra notifications@github.com wrote:

> I'm [image: :-1:] on this because it's just too site-specific. It's a
> bunch of highly browser- and file type specific rules. That kind of
> site-specific policy really shouldn't be in a generic NixOS module.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9407#issuecomment-134523359.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
