From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 06:36:51 +0000
Message-ID: <45101.c413441291@nixpkgs.nixlore.dev>
In-Reply-To: <45101@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#issuecomment-413441291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45101&attempt_id=770ce05e-7cc7-4ecf-94da-6f7e4444874e)

Attempted: microcodeIntel

Partial log (click to expand)
```
no Makefile, doing nothing
installing
iucode_tool: Writing selected microcodes to: kernel/x86/microcode/GenuineIntel.bin
3413 blocks
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dy3r3khdc34naac5hybaq0j0hlcs91b7-microcode-intel-20180807
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dy3r3khdc34naac5hybaq0j0hlcs91b7-microcode-intel-20180807
checking for references to /build in /nix/store/dy3r3khdc34naac5hybaq0j0hlcs91b7-microcode-intel-20180807...
/nix/store/dy3r3khdc34naac5hybaq0j0hlcs91b7-microcode-intel-20180807
```
