From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nfs-utils, tcp_wrappers, libnfsidmap: cleanup, fix w/musl
Date: Tue, 24 Apr 2018 22:39:48 +0000
Message-ID: <39448.c384102277@nixpkgs.nixlore.dev>
In-Reply-To: <39448@nixpkgs.nixlore.dev>
References: <39448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39448#issuecomment-384102277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39448&attempt_id=a5a3aec4-7c17-49fd-8f98-eaeb3acb1903)

Attempted: libnfsidmap, nfs-utils

Partial log (click to expand)
```
shrinking /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/bin/mount.nfs
shrinking /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/bin/nfsdcltrack
shrinking /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/etc/systemd/system-generators/nfs-server-generator
gzipping man pages under /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/bin
patching script interpreter paths in /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1
/nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/bin/start-statd: interpreter directive changed from "/bin/sh" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/sh"
/nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1/bin/osd_login: interpreter directive changed from "/bin/bash" to "/nix/store/67jl332fgxr2yi7cw1hjxjsvi9znsl53-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rhqvl3idv9y2id68d2ymq0rbcpmbxp0f-nfs-utils-2.1.1...
```
