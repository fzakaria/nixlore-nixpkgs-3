From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Wed, 25 Nov 2015 22:01:38 +0000
Message-ID: <11261.c159741388@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159741388
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build a fully featured Python 2.7 kernel for Jupyter. If you remove all the Python 2.7 expressions, it does work, but the 2.7 part is the important bit. 

It's not clear what specifically causes a problem here for me. Clearly, two different parts depend on different libraries of requests, but I don't know which parts nor why. 

Clearly, there exist people who use a version of Jupyter with 2.7, so some configuration should work.  
On Wed Nov 25 21:53:16 2015 Frederik Rietdijk notifications@github.com wrote:

> Could you explain what you're trying to do here? This is no small
> expression...
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159729143
