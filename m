From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Fully declarative modules
Date: Fri, 23 Jan 2015 18:36:14 +0000
Message-ID: <2563.c71241191@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563#issuecomment-71241191
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot speak for @edolstra or @rbvermaa, obviously, but my personal interpretation of the project's policy is that every "collaborator" is free to commit any change (after some reasonable grace period for others to review it). There's no "ownership" of certain parts of Nixpkgs. If you got commit rights then go ahead and commit!

However, if you commit a change that causes trouble for someone else, then the general expectation is that the committer takes responsibility for remedying those issues. This doesn't mean that you have to personally fix every single problem in arcane parts of the package tree, but there should be a sense that the committer takes those issues seriously and makes an effort to get everything back into a working state. If in doubt, that means reverting the entire change and going back to the drawing board.

Personally, I won't press the merge button because I don't understand what exactly this patch does and I don't want to be responsible for breaking other people's system in a way that I can neither predict nor fix. My impression is that many others feel the same way. So everyone seems to be looking at @edolstra, because we expect him to understand everything, but that's not a reasonable expectation. My guess is that Eelco has no clue about the potential side-effects of this change either (otherwise he would have pointed them out).
