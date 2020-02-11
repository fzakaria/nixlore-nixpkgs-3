From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Tue, 11 Feb 2020 16:06:21 +0000
Message-ID: <77622.c584710795@nixpkgs.nixlore.dev>
In-Reply-To: <77622@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#issuecomment-584710795
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something went horribly wrong when pushing new changes, I guess I did something wrong while trying to rebase the commits. I did a force push to clear up the mess.

@Infinisil, I made a change to address your issue, we now only look at the hour independently of the day. Do you agree that this fixes the issue that you raised?
