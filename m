From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Sun, 22 Oct 2017 15:18:18 +0000
Message-ID: <29952.c338485174@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#issuecomment-338485174
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh I have some confusion here.

The PR is still open but I noticed that its commits have landed on `release-17.09` by now, for example https://github.com/NixOS/nixpkgs/commit/1be7119b20370017469d6f6988a597da5fb0f142

I noticed this only by the Github info message [here](https://github.com/NixOS/nixpkgs/pull/29062#ref-commit-1be7119):

> fpletz added a commit that referenced this pull request 8 days ago

I'm of course OK with those picks since I requested them here, but I do have two questions about it:

* The first one probably to @fpletz: How comes the individual commits are interleaved with other commits, as opposed to be one after the other like in the PR? Is there some tooling involved that I don't know about yet?
* How can I learn that such picks happened, so that I can do cleanup actions like close this PR?

---

(I also noticed that I typoed the PR title to glusterfs `1.2` instead of `3.12`, will fix that now.)
