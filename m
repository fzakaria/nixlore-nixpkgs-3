From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipmi: 1.6.1 -> 1.6.2
Date: Mon, 07 May 2018 11:15:23 +0000
Message-ID: <40108.c387033940@nixpkgs.nixlore.dev>
In-Reply-To: <40108@nixpkgs.nixlore.dev>
References: <40108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40108#issuecomment-387033940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40108&attempt_id=b9268276-f824-442c-bc73-33181eaa3617)

Attempted: freeipmi

Partial log (click to expand)
```
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/etc/init.d/bmc-watchdog: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/etc/init.d/ipmidetectd: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/etc/init.d/ipmiseld: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/bmc-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/ipmi-chassis-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/ipmi-pef-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/ipmi-sensors-config: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/ipmimonitoring: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2...
moving /nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/sbin/* to /nix/store/g447zn3rvabmg3gi8cpg86k268hlbsly-freeipmi-1.6.2/bin
```
