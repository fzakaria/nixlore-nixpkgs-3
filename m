From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.10 -> 2.2.11
Date: Tue, 06 Nov 2018 23:08:09 +0000
Message-ID: <49844.c436442617@nixpkgs.nixlore.dev>
In-Reply-To: <49844@nixpkgs.nixlore.dev>
References: <49844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49844#issuecomment-436442617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49844&attempt_id=c562bcf4-6f69-4bab-a8e0-1c114015f348)

Attempted: gnupg

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnupg-2.2.11.drv-0/gnupg-2.2.11'
post-installation fixup
gzipping man pages under /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/lib  /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/libexec  /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/bin  /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/sbin
patching script interpreter paths in /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11
/nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
/nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/ixr5kls084hdlrs1wcy4c1q9fyw3rxfb-bash-4.4-p23/bin/sh"
moving /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/sbin/* to /nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11/bin
/nix/store/55phyg1qmpbyxiknvwyznjv265b0a37s-gnupg-2.2.11
```
