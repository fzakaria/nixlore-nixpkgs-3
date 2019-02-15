From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.87-153 -> 4.14.94-155
Date: Fri, 15 Feb 2019 18:39:14 +0000
Message-ID: <55845.c464154653@nixpkgs.nixlore.dev>
In-Reply-To: <55845@nixpkgs.nixlore.dev>
References: <55845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55845#issuecomment-464154653
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if this kernel bump includes the patch from https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8099b047ecc431518b9bb6bdbba3549bbecdc343 without having also been reverted, it will break NixOS.
