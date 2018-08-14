From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-gpu-tools: 1.22 -> 1.23
Date: Tue, 14 Aug 2018 20:32:56 +0000
Message-ID: <45040.c413006309@nixpkgs.nixlore.dev>
In-Reply-To: <45040@nixpkgs.nixlore.dev>
References: <45040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45040#issuecomment-413006309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45040&attempt_id=1bf563b7-b142-4b86-acc8-b2fafdbc9523)

Attempted: intel-gpu-tools

Partial log (click to expand)
```
shrinking /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/libexec/igt-gpu-tools/pm_rps
shrinking /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/libexec/igt-gpu-tools/pm_rpm
shrinking /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/lib/intel_aubdump.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/lib  /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/libexec  /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/bin
patching script interpreter paths in /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23
/nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/bin/intel_gpu_abrt: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/bin/intel_aubdump: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23/libexec/igt-gpu-tools/ddx_intel_after_fbdev: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/kf12kgfx56ncfsc6mflc1ycsl01kvmgk-intel-gpu-tools-1.23...
```
