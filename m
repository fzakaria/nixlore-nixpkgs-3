From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Sun, 10 May 2020 16:55:39 +0000
Message-ID: <87450.c626357274@nixpkgs.nixlore.dev>
In-Reply-To: <87450@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#issuecomment-626357274
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(While we iterate on the reviews, I'll leave my commits unsquashed so you can read incremental diffs, but once we get something we're happy with I'll rebase/cleanup the git history prior to merging.)

I've updated with the comments.  As alluded to in https://github.com/NixOS/nixpkgs/pull/87440#discussion_r422668974, I think there's some work to be done on the lower half of the manual as well, particularly around how to handle overlays and the examples involved.  Right now it feels a little convoluted and I'd like to highlight the most standard use cases first; but ideally I'd like to do that in a follow-up PR focused on that topic and keep this one focused on the new user onboarding tutorial.  In the meantime I've fixed the blatant error on `numpy`'s version, but it's not a particularly useful example at the moment.
