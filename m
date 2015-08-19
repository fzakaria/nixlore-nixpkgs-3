From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suspend does not trigger, despite desktopManagerHandlesLidAndPower = false
Date: Wed, 19 Aug 2015 16:59:24 +0000
Message-ID: <9313.c132695458@nixpkgs.nixlore.dev>
In-Reply-To: <9313@nixpkgs.nixlore.dev>
References: <9313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9313#issuecomment-132695458
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it may be the same as this issue - https://bugs.launchpad.net/ubuntu/+source/systemd/+bug/1444166

I'll close this bug until we get systemd-2.19 or higher in NixOS and I can test if the new configuration option fixes it.
