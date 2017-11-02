From: "cruizh" <cruizh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 18:29:16 +0000
Message-ID: <31129.c341516622@nixpkgs.nixlore.dev>
In-Reply-To: <31129@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#issuecomment-341516622
X-GitHub-Login: cruizh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>1. We do not merge to stable without first merging to master.

Sorry, this was my first time submitting changes and I found [the manual](https://nixos.org/nixpkgs/manual/#chap-submitting-changes) a bit confusing, suggesting I edit off the release branch (and then obviously rebasing to master is a mess). Furthermore, the [CONTRUBTING](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) document did not specify which branch to pull request. Still, point taken. This change (if wanted) should be merged to master instead.

>2. We do not upgrade stable without good reason. Why do you want it upgraded? Skype 5 seems to work fine.
>3. Currently skypeforlinux 8 will require a lot of effort to maintain because they delete old minor versions as soon as they release new ones, and they change 8 much more often than 5.

Fair enough.

>One thing we could definitely do is merge skypeforlinux 8 into master under a new attribute skypeforlinux8 if either its name is not skypeforlinux-${version}, or it is adjusted with lowPrio.

This would be an interesting solution, but I feel I do not have the knowledge to properly discuss it.
