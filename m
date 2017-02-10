From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: update default cases from KDM/KDE4 to SDDM/KDE5
Date: Fri, 10 Feb 2017 16:08:38 +0000
Message-ID: <22610.c278985414@nixpkgs.nixlore.dev>
In-Reply-To: <22610@nixpkgs.nixlore.dev>
References: <22610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22610#issuecomment-278985414
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, we should not remove KDE 4 just yet. I switched to KDE 5 for a while but it didn't work very well for me, so I went back to KDE 4...

> To be fair, my hardware is unusual (a g-sync monitor). I have long since stopped expecting unusual hardware to work in Linux.

@edolstra @Baughn Are there issues filed and have you tagged me in them? To the best of my knowledge, KDE 5 runs absolutely perfectly.

In all seriousness, it should be extremely embarrassing that we even ship KDE 4 at this point. I say this in all seriousness: running KDE 4 on NixOS is about the least-secure thing you could possibly do and if you can't upgrade to KDE 5, you would be better off (from a security standpoint) uninstalling NixOS and installing Windows XP. Windows XP has had security updates more recently than KDE 4, and that's not even considering the fact that NixOS has never had a KDE 4 maintainer.
