From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: add linux 3.12-rc2
Date: Wed, 25 Sep 2013 11:11:02 +0000
Message-ID: <1010.c25078010@nixpkgs.nixlore.dev>
In-Reply-To: <1010@nixpkgs.nixlore.dev>
References: <1010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1010#issuecomment-25078010
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can already use user namespaces even before 3.12, except if you're using XFS.
Unfortunately so far the decision has been to not add release canidates to nixpkgs, so I think it's best if you add the kernel in your configuration.nix until the final release has taken place.

Ref: #895
