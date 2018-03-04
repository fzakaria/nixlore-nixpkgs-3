From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newt: 0.52.15 -> 0.52.20
Date: Sun, 04 Mar 2018 18:06:17 +0000
Message-ID: <35919.c370249845@nixpkgs.nixlore.dev>
In-Reply-To: <35919@nixpkgs.nixlore.dev>
References: <35919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35919#issuecomment-370249845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35919&attempt_id=485508ad-496a-4660-b85f-314e30398d32)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20
shrinking /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20/bin/whiptail
shrinking /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20/lib/libnewt.so.0.52.20
gzipping man pages under /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20/share/man/
strip is /nix/store/ki5nz16mh8h8qngsxi6wfr38ifzi064i-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20/lib  /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20/bin 
patching script interpreter paths in /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20
checking for references to /tmp/nix-build-newt-0.52.20.drv-0 in /nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20...
/nix/store/b95d1yqmic3hfrgifw5c8c7bswa2mjxv-newt-0.52.20
```
