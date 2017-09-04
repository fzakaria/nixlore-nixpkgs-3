From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:58:29 +0000
Message-ID: <28947.r60335061@nixpkgs.nixlore.dev>
In-Reply-To: <28947@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#pullrequestreview-60335061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> How can there be so many broken packages? Shouldn't nox-review provide quite good protection against it? I guess packages can break if there happens some conflicting changes in separate branches and then they are both merged. But these failures seem like the package definition is broken itself.

Occasionally we have mass-rebuilds, and which require fixups by many maintainers.

> Btw, you had upgraded magic-wormhole package from 0.9.2 to 0.10.2. Did you actually manage to build it? It broke for me at least, but this should fix it.

No. I've begun with bumping lots of Python packages, in an effort to get a more up to date package set.
I don't test/fix all of them because I don't have the time for that. This will however distribute the work over other maintainers, as intended ;)
