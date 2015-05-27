From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Add kernel modules for shared folders support
Date: Wed, 27 May 2015 15:47:15 +0000
Message-ID: <8004.c105968738@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004#issuecomment-105968738
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valid points. My reasoning behind separating them into two packages was that vmtoolsd and the utilities were not tied to any specific kernel version and we'd be recompiling them for each kernel. However I guess it's not that much extra work and it would be cleaner.

Agreed, I wish there'd be a good source for the patches we could use instead incorporating them. Couple of other expressions are also pulling patches from archlinux so perhaps we should follow the same approach here.

I'll try and clean it up a bit.
