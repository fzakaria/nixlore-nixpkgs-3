From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.3.4 -> 2.4
Date: Wed, 14 Nov 2018 01:05:06 +0000
Message-ID: <48872.c438498602@nixpkgs.nixlore.dev>
In-Reply-To: <48872@nixpkgs.nixlore.dev>
References: <48872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48872#issuecomment-438498602
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus and I also (separately) checked for xpra recently. (Pinging in case there's interest.)

Though, I thought xpra was only half-broken, but trying to use `xpra shadow` fails miserably right now. *Sighs*. Looks like there's a **bunch** of path hardcoding inside xpra (it tries to generate a `~/.xpra/run-xpra` helper, among others).

 +1 for marking broken.
