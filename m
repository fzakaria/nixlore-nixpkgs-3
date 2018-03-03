From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Sat, 03 Mar 2018 05:24:23 +0000
Message-ID: <36168.c370120284@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-370120284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36168&attempt_id=15bb77c6-6ef8-499f-9c36-2dda5f2d1f65)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
shrinking /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/haproxy-systemd-wrapper
shrinking /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/haproxy
gzipping man pages under /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin 
patching script interpreter paths in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
checking for references to /tmp/nix-build-haproxy-1.7.9.drv-0 in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9...
moving /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/* to /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/bin
/nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
```
