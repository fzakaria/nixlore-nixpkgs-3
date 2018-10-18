From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Thu, 18 Oct 2018 12:42:11 +0000
Message-ID: <46304.c430993421@nixpkgs.nixlore.dev>
In-Reply-To: <46304@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#issuecomment-430993421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46304&attempt_id=69517e90-2a8e-498e-b21a-865208f5dd24)

Attempted: python3Packages.gpgme

Partial log (click to expand)
```
shrinking /nix/store/p265lww9xk8lzg0fbjlvwg936w67bny9-gpgme-1.12.0-dev/bin/gpgme-json
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p265lww9xk8lzg0fbjlvwg936w67bny9-gpgme-1.12.0-dev/bin
patching script interpreter paths in /nix/store/p265lww9xk8lzg0fbjlvwg936w67bny9-gpgme-1.12.0-dev
/nix/store/p265lww9xk8lzg0fbjlvwg936w67bny9-gpgme-1.12.0-dev/bin/gpgme-config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/p265lww9xk8lzg0fbjlvwg936w67bny9-gpgme-1.12.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lbrvq1bw203d0939c2n16x2ns6gaja13-gpgme-1.12.0-info
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lbrvq1bw203d0939c2n16x2ns6gaja13-gpgme-1.12.0-info
checking for references to /build in /nix/store/lbrvq1bw203d0939c2n16x2ns6gaja13-gpgme-1.12.0-info...
```
