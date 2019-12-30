From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Add enableOnBoot option
Date: Mon, 30 Dec 2019 18:55:11 +0000
Message-ID: <76480.c569763493@nixpkgs.nixlore.dev>
In-Reply-To: <76480@nixpkgs.nixlore.dev>
References: <76480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76480#issuecomment-569763493
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't mean to offend you and that was needlessly polarizing. We're on the same team :) (team Nix)

I'm not offended, no worries.   
I was arguing against an argumentation/comment that I thought was poor because it tried to argue against an argument taken out of context and thereby robbed of its sense.  
Whose argument it was against and who made it don't matter to me.

> I'm trying to help you with naming, as you've indicated that it needed attention.

You're more than welcome to do and continue doing that as far as I'm concerned.

> Yes, always _creating_ the container is a good idea (or good default*). What should be configurable is after which events to start it.

That's exactly right and made me think of a good point just now: This PR's option is only binary.   
Maybe it'd be better to make the whole `WantedBy` configurable with `[ multi-user.target ]` as the default.

> (* An `enable` option to inhibit even the creation, analogous to https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.enable might make sense, but that's speculative at this point.)

Might be a good idea to open a separate issue/PR for that option.
