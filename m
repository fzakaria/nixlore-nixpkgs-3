From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Sat, 03 Sep 2016 17:55:29 +0000
Message-ID: <14392.c244560613@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-244560613
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for bringing this up again. I also think is is a very useful change. [Debian](https://anonscm.debian.org/cgit/kernel/linux.git/tree/debian/config/config?h=debian/3.16.36-1%2bdeb8u1&id=45b96bcd856903541e09183a230125478fc23bb6#n6093) and [Arch](https://wiki.archlinux.org/index.php/security#ptrace_scope) also have Yama LSM enabled by default, though the Red Hat based distributions don't. [Chrome also checks for this](https://linux-audit.com/protect-ptrace-processes-kernel-yama-ptrace_scope/google-sandbox-with-yama-lsm-enforcing/) in `chrome://sandbox`.

@domenkozar What's your take on this?
