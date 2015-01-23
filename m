From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 23 Jan 2015 07:22:13 +0000
Message-ID: <5623.c71156446@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-71156446
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree on the myEnvFun GC root although there is work being done on
non-nixos services which would supersede myEnvFun I think.

Shall we take the Python options presented here and put them on the Wiki or
should there be a canonical way documented in the manual?

On Fri Jan 23 2015 at 6:29:17 AM Michael Raskin notifications@github.com
wrote:

> > At first glance, I thought `myEnvFun` added features not found in
> > `nix-shell` (aside from producing a binary that drops you a in a shell),
> > but now I see that `nix-shell` does pretty much everything as expected. I'm
> > of the opinion that `myEnvFun` should be deprecated, unless there's some
> > special feature I'm not aware of.
> 
> The very fact that myEnvFun builds an output that can be made a GC root
> is already a useful feature.
> 
> I would also say that using myEnvFun seems cleaner when I try to write
> down a definition of an environment where I am not going to build
> anything.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-71149582.
