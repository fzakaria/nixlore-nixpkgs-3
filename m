From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 2.1.1 -> 3.0.0
Date: Fri, 06 Apr 2018 19:20:46 +0000
Message-ID: <38524.c379352039@nixpkgs.nixlore.dev>
In-Reply-To: <38524@nixpkgs.nixlore.dev>
References: <38524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38524#issuecomment-379352039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38524&attempt_id=991e4b0b-e7c8-45c9-b356-e50c781ab92d)

Attempted: lxc

Partial log (click to expand)
```
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/hooks/ubuntu-cloud-prep: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/hooks/mountecryptfsroot: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/hooks/clonehostname: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/templates/lxc-oci: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/templates/lxc-local: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/templates/lxc-download: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/share/lxc/templates/lxc-busybox: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0...
moving /nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/sbin/* to /nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0/bin
/nix/store/qwmn35r16pzx9cs55r65hb886gngvs7z-lxc-3.0.0
```
