From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freefall: hard drive protection on HP/Dell laptops
Date: Thu, 08 Jan 2015 21:43:21 +0000
Message-ID: <5615.c69254726@nixpkgs.nixlore.dev>
In-Reply-To: <5615@nixpkgs.nixlore.dev>
References: <5615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5615#issuecomment-69254726
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peh. It turns out that `freefall.c` only exists under that name since July 2014 - before that it was called `hpfall.c`. Travis refused (still does) to load logs on my current browser so I just assumed it was a transient failure.

I'll pop this back out of `linuxPackages`, into a normal top-level package that simply depends on _one_ supported kernel version.
