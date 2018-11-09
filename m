From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.17 -> 2.0.18
Date: Fri, 09 Nov 2018 22:12:05 +0000
Message-ID: <50075.c437511060@nixpkgs.nixlore.dev>
In-Reply-To: <50075@nixpkgs.nixlore.dev>
References: <50075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50075#issuecomment-437511060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50075&attempt_id=1939bc04-f219-4e9d-8f55-f701a8dcf72b)

Attempted: kexectools

Partial log (click to expand)
```
cannot find section .dynamic
shrinking /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/sbin/vmcore-dmesg
shrinking /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/sbin/kexec
gzipping man pages under /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/share/man/
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/lib  /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/sbin
patching script interpreter paths in /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18
checking for references to /build in /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18...
cannot find section .dynamic
moving /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/sbin/* to /nix/store/fk9lyxmixq095a48b1axb8vzqn96nh4i-kexec-tools-2.0.18/bin
```
