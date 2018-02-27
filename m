From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgap: 4.8.3 -> 4.8.6
Date: Tue, 27 Feb 2018 05:30:59 +0000
Message-ID: <35767.c368752539@nixpkgs.nixlore.dev>
In-Reply-To: <35767@nixpkgs.nixlore.dev>
References: <35767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35767#issuecomment-368752539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35767&attempt_id=a9f70899-1e6a-4412-a56d-3b25347aa7ba)

Partial log (click to expand)
```
make[2]: Leaving directory '/tmp/nix-build-libgap-4.8.6.drv-0/libgap-4.8.6'
make[1]: Leaving directory '/tmp/nix-build-libgap-4.8.6.drv-0/libgap-4.8.6'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6
shrinking /nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6/lib/libgap.so.4.8.6
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6/lib 
patching script interpreter paths in /nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6
checking for references to /tmp/nix-build-libgap-4.8.6.drv-0 in /nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6...
/nix/store/05va3jfhvjfxri7311n92l8dgh3l0f0n-libgap-4.8.6
```
