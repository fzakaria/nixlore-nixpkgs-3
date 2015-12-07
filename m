From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Mon, 07 Dec 2015 19:08:37 +0000
Message-ID: <11480.c162626974@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162626974
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar definitely has a point that it's good style to involve @edolstra in this update. He's the one who put most effort into systemd so far and he's most qualified to judge whether this update may have side-effects that end up being worse than the issue we're trying to fix. Let's give it a day or two so that Eelco has a chance to weigh in, and if it turns out that he can't review this patch for some reason, then we'll merge it without him and hope for the best.
