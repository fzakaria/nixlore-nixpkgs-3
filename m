From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [18.03] Security backport for fuse (CVE-2018-10906)
Date: Sat, 20 Oct 2018 19:01:13 +0000
Message-ID: <48757.c431609231@nixpkgs.nixlore.dev>
In-Reply-To: <48757@nixpkgs.nixlore.dev>
References: <48757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48757#issuecomment-431609231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48757&attempt_id=bc358fc2-cc93-4944-a739-52d6fe66e4e9)

Attempted: fuse, fuse3

Partial log (click to expand)
```
shrinking /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/lib/libulockmgr.so.1.0.1
shrinking /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/lib/libfuse.so.2.9.8
shrinking /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/sbin/mount.fuse
gzipping man pages under /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/lib  /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/bin  /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/sbin
patching script interpreter paths in /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8
checking for references to /build in /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8...
/nix/store/zl3kz9jccf7jdh1hhphnf9xarsaqc5ck-fuse-3.2.5
moving /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/sbin/* to /nix/store/xyn0c3zbnx1f2qiv0sakq6pxkw5x68fl-fuse-2.9.8/bin
```
