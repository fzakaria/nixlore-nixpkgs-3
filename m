From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: Fix configure invocation
Date: Mon, 26 Feb 2018 17:01:11 +0000
Message-ID: <35442.c368572130@nixpkgs.nixlore.dev>
In-Reply-To: <35442@nixpkgs.nixlore.dev>
References: <35442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35442#issuecomment-368572130
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `grep -r parallelBuilding` gives no results before this branch. Is that a typo?

Indeed it is; good catch! I do wish that there were a warning for this.

> Can you also explain how and why `setOutputFlags` helps?

I've clarified in the comment.
