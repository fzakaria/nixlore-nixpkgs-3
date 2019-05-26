From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system regularly freezing
Date: Sun, 26 May 2019 01:33:24 +0000
Message-ID: <61851.c495960812@nixpkgs.nixlore.dev>
In-Reply-To: <61851@nixpkgs.nixlore.dev>
References: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851#issuecomment-495960812
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into setting up a watchdog.

`/sys/class/power_supply/BAT0` seems to be missing ~50% of the times I boot, and the issues seemed to arise at the same time. Should I debug the battery problem separately or just assume I'll figure it out after figuring out the lockup problem?
