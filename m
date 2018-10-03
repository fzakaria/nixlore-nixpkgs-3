From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.19 -> 2.20
Date: Wed, 03 Oct 2018 15:33:03 +0000
Message-ID: <47770.c426682312@nixpkgs.nixlore.dev>
In-Reply-To: <47770@nixpkgs.nixlore.dev>
References: <47770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47770#issuecomment-426682312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47770&attempt_id=c4165c11-661c-46f6-8658-c1d4a2867fc2)

Attempted: libblockdev

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/mpbjiq4ylgz7rgmila8v6p9qpsknnrbf-libblockdev-2.20-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mpbjiq4ylgz7rgmila8v6p9qpsknnrbf-libblockdev-2.20-dev/lib
patching script interpreter paths in /nix/store/mpbjiq4ylgz7rgmila8v6p9qpsknnrbf-libblockdev-2.20-dev
checking for references to /build in /nix/store/mpbjiq4ylgz7rgmila8v6p9qpsknnrbf-libblockdev-2.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/px29bpfm6c650c7aw02cg1gihhhyxv92-libblockdev-2.20-devdoc
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/px29bpfm6c650c7aw02cg1gihhhyxv92-libblockdev-2.20-devdoc
checking for references to /build in /nix/store/px29bpfm6c650c7aw02cg1gihhhyxv92-libblockdev-2.20-devdoc...
/nix/store/hk52frnb0il60b2l7siv2mfkyyx0fgnz-libblockdev-2.20
```
