From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.29.1 -> 1.29.2
Date: Wed, 22 Aug 2018 19:21:51 +0000
Message-ID: <45473.c415149231@nixpkgs.nixlore.dev>
In-Reply-To: <45473@nixpkgs.nixlore.dev>
References: <45473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45473#issuecomment-415149231
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45473&attempt_id=d3862148-de48-4383-9efb-775b31c9b78a)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2
shrinking /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2/bin/busybox
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2/bin  /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2/sbin
patching script interpreter paths in /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2
checking for references to /build in /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2...
moving /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2/sbin/* to /nix/store/gldxyj6q7mgqrla7s4fzas11d0f2mvv0-busybox-1.29.2/bin
```
