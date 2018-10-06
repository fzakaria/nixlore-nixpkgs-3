From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 03:58:47 +0000
Message-ID: <47939.c427543669@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427543669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47939&attempt_id=58493d8c-6e7c-4a89-9a42-06f398bcfc21)

Attempted: jsonnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2
shrinking /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2/bin/jsonnet
shrinking /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2/lib/libjsonnet.so
shrinking /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2/lib/libjsonnet++.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2/lib  /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2/bin
patching script interpreter paths in /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2
checking for references to /build in /nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2...
/nix/store/kq1120l3yrr3l56if96myx88m7w9z58x-jsonnet-0.11.2
```
