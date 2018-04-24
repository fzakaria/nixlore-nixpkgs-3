From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.16 -> 2.0.17
Date: Tue, 24 Apr 2018 20:56:02 +0000
Message-ID: <39430.c384077109@nixpkgs.nixlore.dev>
In-Reply-To: <39430@nixpkgs.nixlore.dev>
References: <39430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39430#issuecomment-384077109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39430&attempt_id=adbb3439-c0db-41c1-9c17-9bcb6e6fdf67)

Attempted: kexectools

Partial log (click to expand)
```
shrinking /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/sbin/vmcore-dmesg
shrinking /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/sbin/kdump
shrinking /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/sbin/kexec
gzipping man pages under /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/share/man/
strip is /nix/store/g6ppn3cjscxg0jw5wcnc7413wwx1fn77-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/sbin
patching script interpreter paths in /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17
checking for references to /build in /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17...
moving /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/sbin/* to /nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17/bin
/nix/store/0cwg2zvjhqfhbmrxirm8cgl46q4bm121-kexec-tools-2.0.17
```
