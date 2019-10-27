From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sun, 27 Oct 2019 23:59:02 +0000
Message-ID: <71967.c546748634@nixpkgs.nixlore.dev>
In-Reply-To: <71967@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#issuecomment-546748634
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: using fetchpatch.

That's so annoying! fetchpatch was the first tool I reached for and I figured a "stripLen" value of 1 should work. The patch failed to apply though. So I tried a couple of other values then reviewed the fetchpatch source code. I even resorted to trying to `sed` the patch before application but all my attempts failed. That's when I resorted to including a patch with the commit.

It's very possible I was just pulling the wrong patch from github, I'm unsure at this point. Thanks for being so helpful @peti, your suggestion worked just fine.
