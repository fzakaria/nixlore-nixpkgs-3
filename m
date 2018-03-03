From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 04:45:43 +0000
Message-ID: <36168.c370117999@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370117999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36168&attempt_id=3084ed99-a280-4a8e-b4c7-eb8297b82e56)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9
shrinking /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/sbin/haproxy-systemd-wrapper
shrinking /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/sbin/haproxy
gzipping man pages under /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/sbin
patching script interpreter paths in /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9
checking for references to /build in /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9...
moving /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/sbin/* to /nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9/bin
/nix/store/5hkdbhg0kqixvfrl4zv7qflqxs7dg99r-haproxy-1.7.9
```
