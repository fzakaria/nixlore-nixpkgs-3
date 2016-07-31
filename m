From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Sun, 31 Jul 2016 20:17:20 +0000
Message-ID: <17407.c236454036@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-236454036
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie 

There will be a shortage of maintainers anyway, as I have advised some people to ask for maintainer rights and they refused to; I have no reason to expect this will diminish.

Patch correctness is not trivial to judge, because for a `glibc` upgrade checking `2.3.6` takes a lot of time.

Given the rebuild time/space requirements, there are and there will be value judgements in applying patches to master or staging/glibc-upgrade/whatever.

`C4:2.3.7` is a net negative for NixPkgs in the MUST form (because we have some package upgrades with minor fixes)

In general. I think `C4` implicitly assumes a project with a build/test time under an hour.
