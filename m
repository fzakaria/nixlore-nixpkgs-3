From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unable to compile/link on darwin
Date: Wed, 28 Jan 2015 20:02:32 +0000
Message-ID: <3592.c71905066@nixpkgs.nixlore.dev>
In-Reply-To: <3592@nixpkgs.nixlore.dev>
References: <3592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-71905066
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pmahoney try building nix with a --pure nix-shell? That's what I needed
under 1.9 to make it build...

On Wed Jan 28 2015 at 3:39:35 PM pmahoney notifications@github.com wrote:

> Sure. I'm still using a similar patch to compile anything on my 10.8
> system. But I'm stuck on Nix 1.7 since I can't get 1.8 to build, and the
> binary package seems to require 10.9 and up. (And nixpkgs now requires Nix
> 1.8, so I'll either be upgrading to 10.10 at some point, unless the
> pure-darwin effort pulls through and supports 10.8...)
> 
> But the whole thing is irrelevant since Nixpkgs only supports 10.9 and up
> (I think?).
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3592#issuecomment-71844353.
