From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.6 -> 5.8
Date: Tue, 01 Aug 2017 07:05:49 +0000
Message-ID: <27636.c319286687@nixpkgs.nixlore.dev>
In-Reply-To: <27636@nixpkgs.nixlore.dev>
References: <27636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27636#issuecomment-319286687
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to get rid of a usage of python.interpreter, to use a python.withPackages instance, but that would be a separate ticket.

That's fine. We still need to fix `python.buildEnv` to use correct meta.

> Thinking about this, it's actually a regression because now pypy can't be built by pypy anymore ...
maybe we need to replicate the behavior of python.interpreter as part of this PR. What do you think, @FRidh ?

Could you clarify? I do not see any regression.
