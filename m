From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nvidiaLegacy340 on unstable release.
Date: Wed, 12 Aug 2015 15:14:59 +0000
Message-ID: <9218.c130338838@nixpkgs.nixlore.dev>
In-Reply-To: <9218@nixpkgs.nixlore.dev>
References: <9218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9218#issuecomment-130338838
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. Really strange looking through the src code of the kernel, it is possible to see that the API change is not made in version [3.18](https://github.com/torvalds/linux/blob/v3.18-rc7/arch/x86/include/asm/paravirt.h) but first in [4.00](https://github.com/torvalds/linux/blob/v4.0/arch/x86/include/asm/paravirt.h).
Maybe some of the kernel headers are wrong?
