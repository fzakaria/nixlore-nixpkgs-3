From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/kubernetes: Patch kube-proxy for iptables 1.6.2 compatibility
Date: Mon, 12 Mar 2018 11:01:04 +0000
Message-ID: <36739.c372270434@nixpkgs.nixlore.dev>
In-Reply-To: <36739@nixpkgs.nixlore.dev>
References: <36739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36739#issuecomment-372270434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only fixed running tests from `release.nix`. I have not actually run all tests. If it works for you merging should be fine
@GrahamcOfBorg test kubernetes.dns kubernetes.rbac
