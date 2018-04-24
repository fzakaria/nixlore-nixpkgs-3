From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nfs-utils, tcp_wrappers, libnfsidmap: cleanup, fix w/musl
Date: Tue, 24 Apr 2018 23:58:25 +0000
Message-ID: <39448.c384116904@nixpkgs.nixlore.dev>
In-Reply-To: <39448@nixpkgs.nixlore.dev>
References: <39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39448#issuecomment-384116904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39448&attempt_id=e79ff4fb-68dc-4cff-b44a-4177d1c9ad5c)

Attempted: libnfsidmap, nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1/bin/rpcdebug
gzipping man pages under /nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1/share/man/
strip is /nix/store/g6ppn3cjscxg0jw5wcnc7413wwx1fn77-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1/bin
patching script interpreter paths in /nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1
/nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1/bin/osd_login: interpreter directive changed from "/bin/bash" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/bash"
/nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1/bin/start-statd: interpreter directive changed from "/bin/sh" to "/nix/store/njrnxg4wvqkfz2qfrxqyrac5lsq5q1jr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1...
/nix/store/qh5pczmmcf5rb4yim0m88aq518vaakn5-libnfsidmap-0.25
/nix/store/z83x9d1hhbzs9jwsw4fnzx3i0jksjksv-nfs-utils-2.1.1
```
