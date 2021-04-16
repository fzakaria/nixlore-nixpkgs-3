From: "khorben" <khorben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support non-Linux kernels in NixOS
Date: Fri, 16 Apr 2021 13:03:53 +0000
Message-ID: <26850.c821159059@nixpkgs.nixlore.dev>
In-Reply-To: <26850@nixpkgs.nixlore.dev>
References: <26850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26850#issuecomment-821159059
X-GitHub-Login: khorben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that the NetBSD kernel supports running Linux binaries natively, and can be booted by Grub. It might not be as trivial as a drop-in replacement of the Linux kernel to get it to effectively work, but this could be another path to solving this issue.
