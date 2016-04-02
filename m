From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] containers: hostbridge and IPv6
Date: Sat, 02 Apr 2016 15:25:59 +0000
Message-ID: <14018.c204737385@nixpkgs.nixlore.dev>
In-Reply-To: <14018@nixpkgs.nixlore.dev>
References: <14018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14018#issuecomment-204737385
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Extending the containers will probably be an endless endeavor. But this now has ipv6, host bridge, real service definitions and tests. I think this is ready for merging into master (would have loved to have this in 16.03).

Making the boot-dependency on network.target only for containers needing it and the macvlans are subject for the next future PRs.

PS: rebased this against the last nixos-unstable-small channel.
