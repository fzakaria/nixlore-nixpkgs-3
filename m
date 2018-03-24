From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme module: update for simp_le v0.8
Date: Sat, 24 Mar 2018 16:54:02 +0000
Message-ID: <37733.c375907554@nixpkgs.nixlore.dev>
In-Reply-To: <37733@nixpkgs.nixlore.dev>
References: <37733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37733#issuecomment-375907554
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm :-/ I don't know why the builder fails on missing .attrs.sh, any idea @grahamc?

It looks like it can't run the test, not that the test fails.

I'm pretty sure about this one, simp_le no longer supports that parameter, so I'll just merge it.
