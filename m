From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Fri, 22 Dec 2017 21:54:54 +0000
Message-ID: <27688.c353680620@nixpkgs.nixlore.dev>
In-Reply-To: <27688@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#issuecomment-353680620
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ping

Ooops, sorry. I cherry-picked these changes, have not invented how to
simplify `mkMergedOptionModule` lines, merged with my modularization
branch, tested it for a while, I wanted to comment on that progress ~a
week ago, but then I though I would better test it some more, but then I
completely lost track of time with other stuff.

All I can say is that it works for me on all my machines, but my
machines have very similar networking configs, so I would feel much
safer if someone else would test this too.

I would also squash three commits from the top, but LGTM anyway.
