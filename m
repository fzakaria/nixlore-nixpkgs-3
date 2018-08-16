From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 08:31:06 +0000
Message-ID: <45101.c413468067@nixpkgs.nixlore.dev>
In-Reply-To: <45101@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#issuecomment-413468067
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45101&attempt_id=adca575a-9ae6-4abd-9761-ebf276b7cf11)

Attempted: microcodeIntel

Partial log (click to expand)
```
no Makefile, doing nothing
installing
iucode_tool: Writing selected microcodes to: kernel/x86/microcode/GenuineIntel.bin
3357 blocks
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0l3vil8q0jfmiqc9sdc9bwcqa5p46x0x-microcode-intel-20180807
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0l3vil8q0jfmiqc9sdc9bwcqa5p46x0x-microcode-intel-20180807
checking for references to /build in /nix/store/0l3vil8q0jfmiqc9sdc9bwcqa5p46x0x-microcode-intel-20180807...
/nix/store/0l3vil8q0jfmiqc9sdc9bwcqa5p46x0x-microcode-intel-20180807
```
