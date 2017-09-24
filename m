From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System Shock 2 on Steam doesn't run
Date: Sun, 24 Sep 2017 18:18:16 +0000
Message-ID: <29709.c331728751@nixpkgs.nixlore.dev>
In-Reply-To: <29709@nixpkgs.nixlore.dev>
References: <29709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29709#issuecomment-331728751
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, `*-steam-fhs/usr/lib32/steam-runtime/usr/lib/i386-linux-gnu/libxcb.so` also contains the symbol.  I actually don't know how library lookups work in these chroot-envs; that might be the issue here.
