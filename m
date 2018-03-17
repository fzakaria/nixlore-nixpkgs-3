From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minissdpd: 1.5.20180203 -> 1.5.20180223
Date: Sat, 17 Mar 2018 06:30:13 +0000
Message-ID: <37220.c373898315@nixpkgs.nixlore.dev>
In-Reply-To: <37220@nixpkgs.nixlore.dev>
References: <37220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37220#issuecomment-373898315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37220&attempt_id=f1742db5-0896-459e-9f3c-aa577ce09ca7)

Attempted: minissdpd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223
shrinking /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/sbin/minissdpd
gzipping man pages under /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/sbin
patching script interpreter paths in /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223
/nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/etc/init.d/minissdpd: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223...
moving /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/sbin/* to /nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223/bin
/nix/store/xc9y7g8hp3rq2lzbm980i7r1fs38857q-minissdpd-1.5.20180223
```
