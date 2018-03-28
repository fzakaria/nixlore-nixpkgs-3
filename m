From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.1 -> 1.28.2
Date: Wed, 28 Mar 2018 15:54:15 +0000
Message-ID: <38004.c376938275@nixpkgs.nixlore.dev>
In-Reply-To: <38004@nixpkgs.nixlore.dev>
References: <38004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38004#issuecomment-376938275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38004&attempt_id=86b1e831-efcd-4f5f-8cd7-48674bd7cd53)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2
shrinking /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2/bin/busybox
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2/bin  /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2/sbin
patching script interpreter paths in /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2
checking for references to /build in /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2...
moving /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2/sbin/* to /nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2/bin
/nix/store/4jyvncdanp510fyxvx1v8bhg9b003j1v-busybox-1.28.2
```
