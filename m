From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose installer ISO's with a newer kernel
Date: Sat, 28 Sep 2019 01:38:04 +0000
Message-ID: <69687.c536140637@nixpkgs.nixlore.dev>
In-Reply-To: <69687@nixpkgs.nixlore.dev>
References: <69687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69687#issuecomment-536140637
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the issues we need to tackle is figure out something like #59863.

Every time the kernel updates, zfs lags behind (understandbly). If we want the new kernel image to be publicized, it needs to be a channel blocker, if it is a channel blocker, it will be blocked for a couple days every upgrades.
