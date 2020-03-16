From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Mon, 16 Mar 2020 14:23:43 +0000
Message-ID: <77622.c599564285@nixpkgs.nixlore.dev>
In-Reply-To: <77622@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#issuecomment-599564285
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> This doesn't show correct behavior when the time span goes through midnight. E.g. with `lower = "23:00"`, `upper = "02:00"` and let's say it runs on Tuesday 01:00, then the condition makes it only reboot if "Tuesday 01:00 is before Tuesday 02:00 and after Tuesday 23:00", which won't be the case.

@Infinisil: Could you re-review and approve if I sufficiently addressed your comments? Thanks!
