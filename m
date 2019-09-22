From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palemoon: 28.7.0 -> 28.7.1
Date: Sun, 22 Sep 2019 22:51:15 +0000
Message-ID: <69206.c533925984@nixpkgs.nixlore.dev>
In-Reply-To: <69206@nixpkgs.nixlore.dev>
References: <69206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69206#issuecomment-533925984
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the MOZ_NOSPAM variable and pinned the used GCC version to 7.* according to [this recommendation I found](https://www.palemoon.org/sourcecode.shtml).
Can't do much testing of the binary rn and haven't figured out why I can't build it locally on my desktop, but it compiles fine in my VM and appears to be working at first glance.
