From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Thu, 17 May 2018 00:03:37 +0000
Message-ID: <40388.c389702975@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-389702975
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coretemp No, your problem is different.

The bug reported in this thread happens even with `services.xserver.videoDrivers = []` (and it only happens when shutting down), so it's clearly not related to the Intel video card drivers.

If you are having problems with the Intel video card drivers, you should file a new bug report.

> I doubt anyone here can mean anything for you, if it really requires Intel to do some work.

Except we don't even know why this bug is happening. We are currently in the "figure out why the bug is happening" stage, so it's unproductive to immediately blame it on Intel and say that there's nothing we can do.

> I don't know how NixOS's Unstable relates to the unstable in e.g. Debian, but I can imagine there is a reason why Intel publishes combinations of versions forming a functioning graphics stack.

NixOS unstable isn't the same as Debian unstable, and in any case the problem happens even with NixOS stable, and in any case the problem is unrelated to Intel.
