From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall: Add support for arbitrary rules for input, output and forward
Date: Sun, 12 Feb 2017 00:56:37 +0000
Message-ID: <12940.r21397087@nixpkgs.nixlore.dev>
In-Reply-To: <12940@nixpkgs.nixlore.dev>
References: <12940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12940#pullrequestreview-21397087
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thank you very much for the PR, it contains some awesome stuff (imho) :smile: 

However, imho it's a bit too late to get this right for `17.3` and would suggest to aim for `17.9` instead (unfortunately at least I don't have the time for a proper review atm and it's a pretty complex change anyway).

There is also an issue (and PR as I just noticed) for switching to `nftables` and I'd personally aim for creating an abstraction layer (should require nixifying the rules, but even that's probably not enough...) so that we can use `iptables`, `nftables`, etc. as "back-ends" (I'll probably create an issue for that, but that has to wait for at least one weak as I don't have the time atm).

(Please note that the review is incomplete, just wanted to note some stuff until I or someone else has the time to do a proper review.)
