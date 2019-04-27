From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Sat, 27 Apr 2019 14:08:56 +0000
Message-ID: <60019.c487289032@nixpkgs.nixlore.dev>
In-Reply-To: <60019@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#issuecomment-487289032
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure I'll get to it later today. Given this is broken in 19.03 is the plan still to backport? If so is the 19.09 release notes the most appropriate place?

I'm not sure if we decided on a process for that. I'd say if it'll be backported to 19.03 too, it should be in the 19.03 changelog.

Problem is that we already released 19.03, so theoretically somebody who already updated to 19.03, had nzbget running, and updates the channel after this is backported, might run into problems.

However, given `nzbget` is pretty broken in 19.03 anyways, I doubt anybody uses it currently, and unbreaking it is fine - but I think we should get some decision from @samueldr or @lheckemann…
