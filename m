From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] a single version attribute for expressions previously using "majorVersion"
Date: Thu, 01 Mar 2018 14:51:19 +0000
Message-ID: <36168.c369615746@nixpkgs.nixlore.dev>
In-Reply-To: <36168@nixpkgs.nixlore.dev>
References: <36168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36168#issuecomment-369615746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36168&attempt_id=420b5a67-0d7a-4b48-ba02-43d6cdd7d294)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
shrinking /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/haproxy
shrinking /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/haproxy-systemd-wrapper
gzipping man pages under /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin 
patching script interpreter paths in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
checking for references to /tmp/nix-build-haproxy-1.7.9.drv-0 in /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9...
moving /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/sbin/* to /nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9/bin
/nix/store/l4n8lj83gx0krhlrzxrh94m1f3nxvsic-haproxy-1.7.9
```
