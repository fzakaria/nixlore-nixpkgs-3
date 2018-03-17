From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minissdpd: 1.5.20180203 -> 1.5.20180223
Date: Sat, 17 Mar 2018 06:30:04 +0000
Message-ID: <37220.c373898304@nixpkgs.nixlore.dev>
In-Reply-To: <37220@nixpkgs.nixlore.dev>
References: <37220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37220#issuecomment-373898304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37220&attempt_id=512682e0-2900-44df-8943-75cfb5160c61)

Attempted: minissdpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223
shrinking /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/sbin/minissdpd
gzipping man pages under /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/sbin
patching script interpreter paths in /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223
/nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/etc/init.d/minissdpd: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223...
moving /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/sbin/* to /nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223/bin
/nix/store/04hpk0894vswi2c6r6i6zsscpqclvb0a-minissdpd-1.5.20180223
```
