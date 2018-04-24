From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.16 -> 2.0.17
Date: Tue, 24 Apr 2018 20:55:50 +0000
Message-ID: <39430.c384077039@nixpkgs.nixlore.dev>
In-Reply-To: <39430@nixpkgs.nixlore.dev>
References: <39430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39430#issuecomment-384077039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39430&attempt_id=06a897e0-cc75-40f5-9e9c-7da5ed58a5e8)

Attempted: kexectools

Partial log (click to expand)
```
shrinking /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/sbin/vmcore-dmesg
shrinking /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/lib/kexec-tools/kexec_test
cannot find section .dynamic
gzipping man pages under /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/share/man/
strip is /nix/store/65ir27a74jycbnjfn1w6n5z701js27di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/lib  /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/sbin
patching script interpreter paths in /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17
checking for references to /build in /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17...
cannot find section .dynamic
moving /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/sbin/* to /nix/store/jf5ar2cf5gihh8rmvr6a71pcirshmfll-kexec-tools-2.0.17/bin
```
