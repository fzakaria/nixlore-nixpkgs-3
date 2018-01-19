From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Fri, 19 Jan 2018 14:18:16 +0000
Message-ID: <33940.c358977959@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-358977959
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We stole most of this part of SLNOS from your mails to "nix-devel"

It is nice that they were useful for you! Note: I probably have an even more weird version right now. My next step is also to finally get fast and non-annoying fully atomic switches (which means read-only `/etc` but I do want to have mutable users… it's complicated but fits OK with what I am actually trying to build).

>> SLNOS sounds like a better service-set upstream for my needs
> Honestly, its not. Yet.

My wishes: understanding that the current choice of init system is a historical accident, some CUPS support, preferably being able to have both source system and what I actually want to run installed at once.

Code quality? Well, if X.org and CUPS start at all, I guess I can compose something out of all that.

If too much incapsulation gets enforced, then I might have some problems…

> make it very hard to push SLNOS patches into public --- the fact which I regret daily

Well, if I start using SLNOS as a service upstream (but I want fresh stuff more than use flags), at least I would have an incentive to push critical-but-safe parts. And I will have slightly lower friction for that .I find it unlikely that all my desires fit perfectly with SLNOS goals, so I will not fully switch. That means I will commit various package updates to Nixpkgs anyway and I will be able to avoid disclosure of SLNOS secrets by ignorance instead of policy.
