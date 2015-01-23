From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 23 Jan 2015 05:29:14 +0000
Message-ID: <5623.c71149582@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-71149582
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At first glance, I thought `myEnvFun` added features not found in `nix-shell` (aside from producing a binary that drops you a in a shell), but now I see that `nix-shell` does pretty much everything as expected. I'm of the opinion that `myEnvFun` should be deprecated, unless there's some special feature I'm not aware of.

The very fact that myEnvFun builds an output that can be made a GC root
is already a useful feature. 

I would also say that using myEnvFun seems cleaner when I try to write
down a definition of an environment where I am not going to build 
anything.
