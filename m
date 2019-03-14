From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: Enable perl modules needed for RSS image fetch
Date: Thu, 14 Mar 2019 19:51:48 +0000
Message-ID: <57629.c473033601@nixpkgs.nixlore.dev>
In-Reply-To: <57629@nixpkgs.nixlore.dev>
References: <57629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57629#issuecomment-473033601
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

19.03 isn't even released yet, indeed — and the process of trying is probably the same as for `master` but with `release-19.03`.

Backport process: rather informal, people see changes that seem safe and fix bugs, and port them to release branches. When a blind cherry-picking is likely to work, mentioning the idea of backporting directly is sometimes enough. In general, it is a completely normal practice to open PRs against `release-…` branches with changes that are either (in some form) present on `master` or proposed for master or make no sense for master at all but make sense for release branches. In the former cases, commit and PR references are very welcome in PR description, in the latter case, explaining why we do not want that on master but do want on release branch is of course a good idea.
