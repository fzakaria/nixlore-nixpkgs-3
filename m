From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package upgrades: Request link to changelog in commit message?
Date: Sun, 18 Nov 2018 16:06:12 +0000
Message-ID: <50483.c439703907@nixpkgs.nixlore.dev>
In-Reply-To: <50483@nixpkgs.nixlore.dev>
References: <50483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50483#issuecomment-439703907
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder what is the share of contributors who never use stable, never
> going to use stable, and are never sure if stable needs a backport in
> the corner cases… I definitely don't actually care about stable even
> if I try to remember in the clear-cut cases.

That's actually part of the reason I want changelogs easily accessible:
to be able to easily review the changelogs of (at least part of) the
updates that are merged into master to scan through for security fixes,
so that even if one backport is forgotten someone would hopefully
notice. (not saying “I” because I know I won't reasonably have time to
review more than a handful of commits compared to the mass merged, but
if enough people do the same we should cover a statistically significant
portion of the bumps)
