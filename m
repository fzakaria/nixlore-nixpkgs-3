From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 17:58:53 +0000
Message-ID: <73494.c554659788@nixpkgs.nixlore.dev>
In-Reply-To: <73494@nixpkgs.nixlore.dev>
References: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494#issuecomment-554659788
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The limitation of memory is the most likely cause, on the Arch Linux front, seems like they use it [1], though not sure whether or not it's enabled by default. As for `HardDPMS`, on the latest few drivers it has been enabled by default.

Actually, judging from how Arch Linux installations work, the service are installed so they are used.

[1] https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/nvidia-utils#n166
