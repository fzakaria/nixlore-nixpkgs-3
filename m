From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libgcrypt: 1.8.2 -> 1.8.3
Date: Thu, 14 Jun 2018 21:43:45 +0000
Message-ID: <42046.c397447914@nixpkgs.nixlore.dev>
In-Reply-To: <42046@nixpkgs.nixlore.dev>
References: <42046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42046#issuecomment-397447914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42046&attempt_id=0b0ccebf-9a3f-4e1f-bcb3-471899e76ab1)

Attempted: libgcrypt

Partial log (click to expand)
```
gzipping man pages under /nix/store/2qyxmkf38ff36bl928xaybqm8krr4685-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qyxmkf38ff36bl928xaybqm8krr4685-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/2qyxmkf38ff36bl928xaybqm8krr4685-libgcrypt-1.8.3-dev
/nix/store/2qyxmkf38ff36bl928xaybqm8krr4685-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/2qyxmkf38ff36bl928xaybqm8krr4685-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7gcsyrppzasmx651g2dq4d7axjrw37wb-libgcrypt-1.8.3-info
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7gcsyrppzasmx651g2dq4d7axjrw37wb-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/7gcsyrppzasmx651g2dq4d7axjrw37wb-libgcrypt-1.8.3-info...
```
