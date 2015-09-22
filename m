From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking: add vswitch option
Date: Tue, 22 Sep 2015 14:25:08 +0000
Message-ID: <10000.c142304596@nixpkgs.nixlore.dev>
In-Reply-To: <10000@nixpkgs.nixlore.dev>
References: <10000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10000#issuecomment-142304596
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as `networkd` doesn't have native support for `Open vSwitch`, yet? So we would have to add it as, e.g., unit with network target anyway, or? Or we would have to wait, which I might not have enough patience for ;) Well, at least that's my understanding of `networkd` so far.
