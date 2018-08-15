From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] perl: build deterministically
Date: Wed, 15 Aug 2018 22:53:15 +0000
Message-ID: <45064.c413364354@nixpkgs.nixlore.dev>
In-Reply-To: <45064@nixpkgs.nixlore.dev>
References: <45064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45064#issuecomment-413364354
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, but it would be nice to see the rationale
> .
> I see that we gave up the neurotic goal of total reproducibility keeping it only for the packages which really need it (for example, fontforge which builds fixed-output-derivations of fonts and leaks own compilation time/user into the font metadata)

Did we give that up? I think it is a very practical goal with big advantages. Everything is not practical, but I'm happy about every additional reproducible package. I see that the effort has stalled a bit, but I would be sad if we actually gave that up.

@CrystalGamma nice, keep us updated when you tested it.
