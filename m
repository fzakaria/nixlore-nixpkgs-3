From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of linuxPackages.perf
Date: Fri, 19 Jan 2018 00:41:47 +0000
Message-ID: <34017.c358830282@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017#issuecomment-358830282
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more digging, and it appears that it is probably caused by a [different kernel bug](https://github.com/torvalds/linux/commit/7a759cd8e8272ee18922838ee711219c7c796a31), which was introduced in 4.8 and fixed in 4.12.
