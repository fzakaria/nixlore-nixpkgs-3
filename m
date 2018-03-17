From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Sat, 17 Mar 2018 00:10:19 +0000
Message-ID: <36739.c373876965@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-373876965
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, all the test changes are now in #37199 and removed from this PR.

This PR should be good to merge in order to fix kubernetes networking.

I doubt I'll be able to finish making the test non-IFD-compatible. I've spent a few hours trying to track down the (last?) stray issue(s) without luck.
