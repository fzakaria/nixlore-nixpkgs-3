From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Fri, 16 Mar 2018 13:53:04 +0000
Message-ID: <37173.c373719563@nixpkgs.nixlore.dev>
In-Reply-To: <37173@nixpkgs.nixlore.dev>
References: <37173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37173#issuecomment-373719563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37173&attempt_id=e1015ad8-9e08-4b50-89ad-611160ca327e)

Attempted: dhcpcd

Partial log (click to expand)
```
shrinking /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/lib/dhcpcd/dev/udev.so
shrinking /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/sbin/dhcpcd
gzipping man pages under /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/lib  /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/libexec  /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/sbin 
/nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1
patching script interpreter paths in /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1
/nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/libexec/dhcpcd-run-hooks: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-dhcpcd-7.0.1.drv-0 in /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1...
moving /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/sbin/* to /nix/store/r7s5qas1qb192iqsgg98ksjdrlila4qh-dhcpcd-7.0.1/bin
```
