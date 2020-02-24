From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.6.3p1 -> 6.6.4p1
Date: Mon, 24 Feb 2020 23:06:53 +0000
Message-ID: <80978.c590594521@nixpkgs.nixlore.dev>
In-Reply-To: <80978@nixpkgs.nixlore.dev>
References: <80978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80978#issuecomment-590594521
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 14:43 24.02.20, Léo Gaspard wrote:
> Right, that thought left my mind when I noticed there was already a PR…
> 
> For 20.03, it's currently on 6.6.2p1, so backporting should hopefully
> not be a problem, I'll let you do it if you agree with me.

PR is #80993


> 19.09, OTOH, is on 6.4.2p1. I'm inquiring whether someone already has a
> patch for it. If not, despite it being a change probably bigger than
> what we would like it to, its changelog doesn't mention any removal or
> change of semantics of configuration, and thus shouldn't be a
> backwards-compatibility hazard should we decide to just bump it to
> 6.6.4p1.

IIRC those changes were very isolated. Can you see if you can spot the
right commits? I am happy to review it.
