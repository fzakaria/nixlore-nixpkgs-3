From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 14:18:27 +0000
Message-ID: <35705.c368892345@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368892345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=c8b97809-e2d1-4ff7-8de3-7b0fe60dee23)

Partial log (click to expand)
```
shrinking /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/share/man/
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/lib  /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1/bin
patching script interpreter paths in /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1
checking for references to /build in /nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1...
/nix/store/yqk5z2raf9fb8yglcpwfqf73qy7fh84z-gdbm-1.14.1
```
