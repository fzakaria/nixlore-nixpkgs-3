From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: 2.0.17 -> 2.0.18
Date: Fri, 09 Nov 2018 22:10:53 +0000
Message-ID: <50075.c437510784@nixpkgs.nixlore.dev>
In-Reply-To: <50075@nixpkgs.nixlore.dev>
References: <50075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50075#issuecomment-437510784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50075&attempt_id=55b89882-4981-4e32-a3be-c08750805077)

Attempted: kexectools

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18
shrinking /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/sbin/vmcore-dmesg
shrinking /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/sbin/kexec
gzipping man pages under /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/sbin
patching script interpreter paths in /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18
checking for references to /build in /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18...
moving /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/sbin/* to /nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18/bin
/nix/store/j7mkdn47np14fb1g2j5qp8zfikjlcm5j-kexec-tools-2.0.18
```
