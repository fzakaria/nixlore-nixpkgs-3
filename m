From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:50:13 +0000
Message-ID: <45563.c415710947@nixpkgs.nixlore.dev>
In-Reply-To: <45563@nixpkgs.nixlore.dev>
References: <45563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45563#issuecomment-415710947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45563&attempt_id=2d1cc512-1840-4556-87e3-627d470ef772)

Attempted: lxc

Partial log (click to expand)
```
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/hooks/ubuntu-cloud-prep: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/hooks/mountecryptfsroot: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/hooks/clonehostname: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/templates/lxc-oci: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/templates/lxc-local: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/templates/lxc-download: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/share/lxc/templates/lxc-busybox: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2...
moving /nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/sbin/* to /nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2/bin
/nix/store/33ncqzsplb041dqisw9bxqz0193g755h-lxc-3.0.2
```
