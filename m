From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 3.19.1 CVE
Date: Tue, 17 Mar 2015 21:17:28 +0000
Message-ID: <6847.c82604301@nixpkgs.nixlore.dev>
In-Reply-To: <6847@nixpkgs.nixlore.dev>
References: <6847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6847#issuecomment-82604301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh torvalds/linux@4e7c22d, using `int` to compute addresses... when I see such programming style in kernel (without any explaining comment), I'd want to cry. So little of using compiler to catch mistakes. Luckily, this problem in particular doesn't seem to have dangerous consequences, only four-times larger chance to predict each address (allegedly).
