From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 22:01:33 +0000
Message-ID: <2111.c39389605@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39389605
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's not for old hardware and we have had the same discussion already sometime in the past. :)

Sometimes I use nix to deploy low footprint VPSes.  Just simply using amd64 with amd64 kernel and full amd64 userspace (libc and everything) results in 50-60% memory and disk space usage increase, usually without any performance benefit (I think the amd64 has more registers more optimized instruction set and stuff, but the memory footprint increment of the programs kill the cache maybe?).

Also, on my desktop I use i686 just because there is some old stuff that's easier to run this way and because I didn't care to upgrade.  I also have a server with normal, modern hardware but running i686, because it has been always running i686 and I don't want to do an upgrade just for fun.

So it's not true, that I only use i686 on old HW, on the other hand I don't have any machine anywhere that doesn't support sse2.  And if I have had some, I doubt I would want to do haskell on them :)
