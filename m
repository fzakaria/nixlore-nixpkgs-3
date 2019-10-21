From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: update cores
Date: Mon, 21 Oct 2019 05:11:22 +0000
Message-ID: <71108.c544351482@nixpkgs.nixlore.dev>
In-Reply-To: <71108@nixpkgs.nixlore.dev>
References: <71108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71108#issuecomment-544351482
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kolbycrouch I should have been more explicit. At this point can you please squash into a single commit? I'll try to compile these all and test a few in the next couple days.
> 
> If anyone else gets around to it before me please comment what you compiled and tested.

Sure thing. Sorry I've been gone from my machine all weekend, I'll try to get this done soon.

I have a question before I do though. Is marking cores that fail to build as "broken" the proper method?

I enable all cores via nixpkgs.config.retroarch and doing that causes nixos-rebuild to fail if I enable broken cores.
