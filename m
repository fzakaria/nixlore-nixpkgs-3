From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix dump
Date: Sat, 21 Sep 2019 09:19:40 +0000
Message-ID: <69195.c533782802@nixpkgs.nixlore.dev>
In-Reply-To: <69195@nixpkgs.nixlore.dev>
References: <69195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69195#issuecomment-533782802
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0deaddict Yes, normally you would do like this:
Checkout release-19.03 and release-19.09 (one at the time) and run:
`git cherry-pick -x 86b83f37b8e70542287195a52dc1b3fd9c33143d` (the commit id is the one from this PR)

And put those in their own branches respectively and make PR's for those branches :)

Just ping me afterwards and I'll merge it :)
