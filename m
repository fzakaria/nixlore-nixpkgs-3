From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Sat, 03 Dec 2016 01:00:57 +0000
Message-ID: <20836.c264602073@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-264602073
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I think @joachifm's point about a formalized writeup of what
_precisely_ you're looking to solve, separate from a list of solutions,
would be very helpful.

---

At a fundamental level, what we need is _trust_. We need to trust that
people merging and pushing code have the project's bests interests in
mind. All of these technical solutions may help add a sanity check,
but without trust they are nothing.

> Well, it does help with continuity even without WOT. After all,
> commit rights are given not to «you» as identified by a
> nation-issued ID, they are given to «you» the intelligence behind
> your old useful commits (on the Internet nobody should care if you
> are a benevolent AI pretending to be a human!); and continuity of
> the signatures increases the chances you are still the same. 

Yes. Agreed.
