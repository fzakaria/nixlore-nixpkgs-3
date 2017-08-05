From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 18:07:50 +0000
Message-ID: <27935.c320460733@nixpkgs.nixlore.dev>
In-Reply-To: <27935@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#issuecomment-320460733
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I think about it, the more I think you are correct. At the same time, it would be valuable to have a "more secure" alternative to a vanilla kernel (even with a hardened config).
Now, I am maintaining the Copperhead hardened linux kernel, which takes some of the grsec/pax things but does proper maintenance (Used to be the Gentoo "hardened kernel" project - https://wiki.gentoo.org/wiki/Hardened_Kernel).

I could imagine using that as a base for a "secure" NixOS...
We could explore how well the kernel config works against that? Let me put together a PR and see what happens there. The trademark thing is something I would not want to mess with so I'd say we let this minipli thing along for now. (although it does work, I am running it right now)
