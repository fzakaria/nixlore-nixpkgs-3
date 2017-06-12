From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Mon, 12 Jun 2017 16:24:12 +0000
Message-ID: <26205.c307841541@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-307841541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor 
In short: upstream does this.
This https://github.com/NixOS/nixpkgs/commit/a996fe849f669e5d1cafed18f299ed6ed4abec84#diff-fab06f256b6956e04e4806ab5b9dabfbR34 says to use units from `utillinux` package.
And `fstrim.timer` unit from `utillinux` package defines `Persistent=true` like you suggested https://github.com/karelzak/util-linux/blob/stable/v2.29/sys-utils/fstrim.timer#L8
