From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 4.0.3 -> 4.1
Date: Sat, 31 Mar 2018 06:20:56 +0000
Message-ID: <38172.c377669951@nixpkgs.nixlore.dev>
In-Reply-To: <38172@nixpkgs.nixlore.dev>
References: <38172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38172#issuecomment-377669951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38172&attempt_id=c570e3ba-b4e9-48b6-8241-1ba297b1b428)

Attempted: swift

Partial log (click to expand)
```
shrinking /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/lib/lldb/clang/lib/linux/libclang_rt.ubsan_standalone-x86_64.so
shrinking /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/lib/lldb/clang/lib/linux/libclang_rt.dyndd-x86_64.so
shrinking /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/lib/lldb/clang/lib/linux/libclang_rt.asan-x86_64.so
gzipping man pages under /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/lib  /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/libexec  /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1/bin
patching script interpreter paths in /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1
checking for references to /tmp/nix-build-swift-4.1.drv-0 in /nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1...
wrong ELF type
/nix/store/qrv2996c20kwacxrahphqcidz60draqi-swift-4.1
```
