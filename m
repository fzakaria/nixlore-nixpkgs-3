From: "DarkStarSword" <DarkStarSword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd-curses not working
Date: Thu, 05 May 2016 01:24:26 +0000
Message-ID: <10281.c217054269@nixpkgs.nixlore.dev>
In-Reply-To: <10281@nixpkgs.nixlore.dev>
References: <10281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10281#issuecomment-217054269
X-GitHub-Login: DarkStarSword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this in Debian testing, and admittedly while I have not checked if the issue is still present upstream, this patch from Arch does the trick:
https://git.archlinux.org/svntogit/packages.git/tree/trunk/wicd-1.7.3-urwid-1.3.0.patch?h=packages/wicd
