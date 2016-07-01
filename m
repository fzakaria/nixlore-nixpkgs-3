From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: improve triaging workflow
Date: Fri, 01 Jul 2016 10:28:32 +0000
Message-ID: <16635.c229913892@nixpkgs.nixlore.dev>
In-Reply-To: <16635@nixpkgs.nixlore.dev>
References: <16635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16635#issuecomment-229913892
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another improvement, IMO, would be to force issuers to write proper test cases
> Like in #16614 (comment), but also pinning nixpkgs version.

The issue template is already asking for "step to reproduce", but there could be a `need: more info` label for cases where there is not enough information.

> I generally open issues with things that need to or could be improved. These are not necessarily bugs, but we need a place to write those issues down as well. Some might fit in the Nixpkgs documentation, some not. 

There should definitely be a special case with `kind: enhancement` issues and let them live as long as there are not implemented or obsolete.
Same should go for `kind: question`.

> For priority labels we have blocker, I wouldn't really go further by micro-optimizing since the priority could differ a lot based on who the issue impacts the most.

My guess was that `blocker` is tied to a milestone and its usage was mostly before a major release of NixOS.

For example, in my opinion, while not being a blocker handling auto-generated data (#15480) should have higher priority than missing icons (#10419).

So having priority could help the other way, labeling less important issues with a lower priority, but you are right that it might bring some unneeded granularity.
