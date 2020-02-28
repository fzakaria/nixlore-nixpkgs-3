From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] sage: 8.9 -> 9.0, switch to python3
Date: Fri, 28 Feb 2020 22:47:25 +0000
Message-ID: <70474.c592764418@nixpkgs.nixlore.dev>
In-Reply-To: <70474@nixpkgs.nixlore.dev>
References: <70474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-592764418
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah I see, this really is a complicated piece of software to package!

Yeah, unfortunately very complicated.

> Thanks for updating me with what's keeping this from happening. I suppose it might be easiest to just wait for sage 9.1 and not have to deal with python2.

Yeah that might be the option I'll go with. Theoretically I could also package sage 9.0 with python2, but then we'd ship sage that is different from the "blessed" version and that would probably only add to the confusion.

> For now I am making due with just SymPy which covers pretty much everything I need to do anyways so thanks for also maintaining that package.

You're welcome! Luckily that one is much easier to package.
