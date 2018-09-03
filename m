From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 18.03/microcode
Date: Mon, 03 Sep 2018 22:40:56 +0000
Message-ID: <46018.c418201280@nixpkgs.nixlore.dev>
In-Reply-To: <46018@nixpkgs.nixlore.dev>
References: <46018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46018#issuecomment-418201280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46018&attempt_id=e7e61250-192f-41e5-bc76-49442fcd8fb7)

Attempted: microcodeIntel

Partial log (click to expand)
```
no Makefile, doing nothing
installing
iucode_tool: Writing selected microcodes to: kernel/x86/microcode/GenuineIntel.bin
3357 blocks
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aki6p88wixf6w601siqjbx5f3gibx69w-microcode-intel-20180807
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/aki6p88wixf6w601siqjbx5f3gibx69w-microcode-intel-20180807
checking for references to /build in /nix/store/aki6p88wixf6w601siqjbx5f3gibx69w-microcode-intel-20180807...
/nix/store/aki6p88wixf6w601siqjbx5f3gibx69w-microcode-intel-20180807
```
