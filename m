From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.3.0 -> 10.3.5
Date: Mon, 19 Nov 2018 04:50:03 +0000
Message-ID: <50670.c439770970@nixpkgs.nixlore.dev>
In-Reply-To: <50670@nixpkgs.nixlore.dev>
References: <50670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50670#issuecomment-439770970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50670&attempt_id=5381ab40-8f58-4e41-be01-d8aaae56541e)

Attempted: open-vm-tools

Partial log (click to expand)
```
/nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5/etc/vmware-tools/resume-vm-default: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5/etc/vmware-tools/poweroff-vm-default: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5...
moving /nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5/sbin/* to /nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/abwyvb0ahxkrbqxlq5vhr67wjpkalr3k-open-vm-tools-10.3.5-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abwyvb0ahxkrbqxlq5vhr67wjpkalr3k-open-vm-tools-10.3.5-dev/lib
patching script interpreter paths in /nix/store/abwyvb0ahxkrbqxlq5vhr67wjpkalr3k-open-vm-tools-10.3.5-dev
checking for references to /build in /nix/store/abwyvb0ahxkrbqxlq5vhr67wjpkalr3k-open-vm-tools-10.3.5-dev...
/nix/store/awkcx8mcnlni4w6vpr2fz2wa05whkvb4-open-vm-tools-10.3.5
```
