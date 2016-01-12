From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what releases we still support
Date: Tue, 12 Jan 2016 20:24:59 +0000
Message-ID: <12322.c171043545@nixpkgs.nixlore.dev>
In-Reply-To: <12322@nixpkgs.nixlore.dev>
References: <12322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12322#issuecomment-171043545
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may sound silly, but what exactly does it mean for a NixOS release to be "supported"?

I suppose that every branch with an active Hydra jobset and an up-to-date binary cache is "supported" to some degree, no? People can open a pull request that changes `release-14.12`, and after a little while every user of that release will get updates. That's pretty decent support.

On the other hand, `release-14.12` is clearly not as well supported as `release-15.09` simply because the number of active NixOS developers running the latter release is much higher than the number of those developers who are running the former. So arguably bugs in 15.09 are more likely to be fixed than those in 14.12. But even so, that's a rather fuzzy metric.

Personally, I wouldn't use a vague term like "supported" in the manual (or elsewhere), and I believe we wisely don't do that.
