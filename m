From: "sprock" <sprock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add CERN's 'root' Application Framework
Date: Thu, 16 Jan 2014 14:30:44 +0000
Message-ID: <1520.c32473112@nixpkgs.nixlore.dev>
In-Reply-To: <1520@nixpkgs.nixlore.dev>
References: <1520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1520#issuecomment-32473112
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Bjørn,

On 01/15/2014 06:35 PM, Bjørn Forsman wrote:

> "cmake.patch: don't use rpath during build." is a misleading patch 
> subject when what your're doing is adding a new package. Please change 
> it to something like "root: new package" or "add the 'root' package", 
> with optionally a separate paragraph with a short description of what 
> the package is/does.
> 
> And please add meta.homepage.
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/pull/1520#issuecomment-32420467.
> 
> Please either add yourself as maintainer or remove the commented out 
> maintainers line.
> 
> I think |name = "root_v5.34.14"| confuses the version parsing logic 
> in nix. Please change it to...

Of course I'm happy to meke these changes.  I'm new to this: should i do 
this on git-hub directly, or git-push from my machine.

Cheers,
Roger
