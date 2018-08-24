From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mblaze: 0.3.2 -> 0.4
Date: Fri, 24 Aug 2018 07:46:30 +0000
Message-ID: <45555.c415680439@nixpkgs.nixlore.dev>
In-Reply-To: <45555@nixpkgs.nixlore.dev>
References: <45555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45555#issuecomment-415680439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45555&attempt_id=cac82040-f7e4-48d1-badf-6e06d7892ef4)

Attempted: mblaze

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin
patching script interpreter paths in /nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/museragent: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/mquote: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/mmkdir: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/mless: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/mcom: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4/bin/mcolor: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/vz2ppga20x31xmcp4n3i3mbhmrqv1y2k-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4...
/nix/store/xf7r0b9d5xrfa4iyiifjn3z730f6x7wa-mblaze-0.4
```
