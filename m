From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] os-prober: fix dependencies for version >= 1.75
Date: Thu, 31 May 2018 19:53:58 +0000
Message-ID: <41133.c393659176@nixpkgs.nixlore.dev>
In-Reply-To: <41133@nixpkgs.nixlore.dev>
References: <41133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41133#issuecomment-393659176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41133&attempt_id=abe6fd39-56b0-4d7d-b597-4b4fde74485e)

Attempted: os-prober

Partial log (click to expand)
```
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/linux-boot-probes/mounted/40grub2: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/linux-boot-probes/50mounted-tests: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/os-probes/init/10filesystems: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/os-probes/mounted/90linux-distro: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/os-probes/mounted/40lsb: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/lib/os-probes/50mounted-tests: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/bin/linux-boot-prober: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76/bin/os-prober: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76...
/nix/store/ws49vahw8r2971cbscwbwdkp2fmhzbdw-os-prober-1.76
```
