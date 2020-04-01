From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.03] hobbes: init at 2020-03-10
Date: Wed, 01 Apr 2020 18:31:46 +0000
Message-ID: <84002.c607419628@nixpkgs.nixlore.dev>
In-Reply-To: <84002@nixpkgs.nixlore.dev>
References: <84002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84002#issuecomment-607419628
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you checkout my branch, build it, and verify that `hobbes` runs as you'd expect, that's sufficient (post a PR comment stating results, one way or the other).

I've verified that it at least builds; trying to figure out why OfBorg is unhappy evaluating the set, but I expect it's an issue related to the release-20.03 branch itself, not this PR.
