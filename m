From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we avoid issue & PR rot? (was: [Nix-dev] Too many open issues)
Date: Mon, 26 Sep 2016 16:50:20 +0000
Message-ID: <17407.c249627781@nixpkgs.nixlore.dev>
In-Reply-To: <17407@nixpkgs.nixlore.dev>
References: <17407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17407#issuecomment-249627781
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 26/09/16 17:39, Michael Raskin wrote:

> @zimbatm https://github.com/zimbatm From time to time I run
> |vanity.sh|, select people with tens and tens of accepted commits in
> master, diff this with the NixOS/NixPkgs team list at GitHub and spam
> people with invitations… This is aimed at improving the uniformity
> («judging from the project's current traditions, if you ask for commit
> rights now, you will probably get them»).
>
> But it takes some time to review PR merge history of tens of people (I
> filter by commit count, then look at PR history). @zimbatm
> https://github.com/zimbatm do you want to join and also do the mass
> mailing from time to time?
>
> Would it be beneficial to have some sort of formal application process?
> Discovery might be hard but I think it would make reviewing the possible
> candidates easier. For example I can imagine something like this
> (numbers can be debate upon):

---------8<---------------------

To become a nixpkgs reviewer you must have the following:
- At least 10 accepted contributions.
- At least 3 of them should be non-trivial.
- Have had at least Z days between your first and last accepted commit.

Your expectations as a contributor:
- Review and merge others contributions provided that:
  - You understand the work done.
  - There are no unresolved objections from other reviewers.
- Not merge your own work without 1 other approval from a reviewer.

If you fit these three requirements  and agree to the responsibilities
please file a ticket in the nixos/nixpkgs repository with the title
"[reviewer-application] $your_name" and tag @kevincox and [insert two
other "approvers" here].

---------8<---------------------

Put it in a file in the nixpkgs root so that it can be modified in a
trackable way (and the changes be debated on). And then hopefully you
can focus on reviewing the applicants which should have a higher payoff
rate then whoever is picked up by the script.

Assuming that enough people are interested in applying themselves this
is probably easier then trolling through all contributors to see who
would accept the privilege.

Cheers, Kevin
