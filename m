From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.3p1 -> 6.6.4p1
Date: Mon, 24 Feb 2020 22:43:41 +0000
Message-ID: <80978.c590586872@nixpkgs.nixlore.dev>
In-Reply-To: <80978@nixpkgs.nixlore.dev>
References: <80978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80978#issuecomment-590586872
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, that thought left my mind when I noticed there was already a PR…

For 20.03, it's currently on 6.6.2p1, so backporting should hopefully
not be a problem, I'll let you do it if you agree with me.

19.09, OTOH, is on 6.4.2p1. I'm inquiring whether someone already has a
patch for it. If not, despite it being a change probably bigger than
what we would like it to, its changelog doesn't mention any removal or
change of semantics of configuration, and thus shouldn't be a
backwards-compatibility hazard should we decide to just bump it to
6.6.4p1.

Andreas Rammhold <notifications@github.com> writes:

> We still have to backport some version of those fixes to 19.09 and 20.03. As at least one of them provides some kind of remote code execution this has rather high severity.
>
> Thoughts? @Ekleog
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/80978#issuecomment-590561939
