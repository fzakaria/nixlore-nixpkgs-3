From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.1.0 -> 1.1.1
Date: Thu, 14 Jun 2018 11:17:37 +0000
Message-ID: <41995.c397259752@nixpkgs.nixlore.dev>
In-Reply-To: <41995@nixpkgs.nixlore.dev>
References: <41995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41995#issuecomment-397259752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41995&attempt_id=7d6b7753-3a07-44a8-8d59-1d99e3c71e09)

Attempted: libnftnl

Partial log (click to expand)
```
 /nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin/install -c -m 644 libnftnl.pc '/nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1/lib/pkgconfig'
make[2]: Leaving directory '/build/libnftnl-1.1.1'
make[1]: Leaving directory '/build/libnftnl-1.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1
shrinking /nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1/lib/libnftnl.so.7.3.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1/lib
patching script interpreter paths in /nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1
checking for references to /build in /nix/store/mmg2pn2acsbya5c6nsx780hwfnxjjhg5-libnftnl-1.1.1...
```
