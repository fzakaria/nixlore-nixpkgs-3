From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memtest86-efi: init at 8.0
Date: Sun, 05 May 2019 11:01:07 +0000
Message-ID: <60967.c489415329@nixpkgs.nixlore.dev>
In-Reply-To: <60967@nixpkgs.nixlore.dev>
References: <60967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60967#issuecomment-489415329
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining. :)

Regarding base memtest86 age -> I'd rather alias the current `memtest86` to `memtest86plus` which is still free/libre and [receives updates from coreboot](https://review.coreboot.org/cgit/memtest86plus.git/).
(I'm willing to craft a PR for this)

Since this new variant is unfree users will need additional steps to use it. That's why I don't think it should take over the current `memtest86` attribute name.
