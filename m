From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade the nightly rust on 15.09
Date: Mon, 22 Feb 2016 19:33:52 +0000
Message-ID: <13371.c187337574@nixpkgs.nixlore.dev>
In-Reply-To: <13371@nixpkgs.nixlore.dev>
References: <13371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13371#issuecomment-187337574
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Thank you for the comments and review, here is my to-do which I'll address ASAP:
- [x] re: master, then rebasing to 15.09: OK we can do that. There are several updates then which could have been backported. Since they had not, I thought it was going to be maintained separately for 15.09. I'll resubmit a PR based on master.
- [x] re: shortVersion: Makes sense, can-do.
- [x] re: commit message: I think I knew this and did it correctly, but a squash later down the road ruined the message. Will fix.
- [x] re: cc / ar patches: I wasn't entirely sure it was necessary anymore, and may have misunderstood a different diff I had seen in another tree. I'll restore this (and update the patch, since it no longer applies. May also be fixed by the master rebase.)
