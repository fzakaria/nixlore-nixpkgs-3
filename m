From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Sun, 29 Apr 2018 16:52:52 +0000
Message-ID: <39225.c385264985@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-385264985
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this problem on my Rock64 (aarch64, running linux [4.16.0-rc6](https://github.com/ayufan-rock64/linux-mainline-kernel/tree/027e722bb005d95adae3957306f7b6755c2b203d)).

I confirmed that this issue is still present with kernel 4.16.5 on x86_64.

I tested ZFS on Arch Linux with kernel 4.16.5 and ZoL 0.7.8, which works fine. It seems like the problem is caused by something specific to NixOS, possibly only on x86.
