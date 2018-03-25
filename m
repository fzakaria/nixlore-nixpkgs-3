From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Sun, 25 Mar 2018 23:14:41 +0000
Message-ID: <37807.c376011790@nixpkgs.nixlore.dev>
In-Reply-To: <37807@nixpkgs.nixlore.dev>
References: <37807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37807#issuecomment-376011790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37807&attempt_id=ddf3747a-9cdd-4e1c-9bff-9c6f6fd34567)

Attempted: libpipeline

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpipeline-1.5.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0
shrinking /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0/lib/libpipeline.so.1.5.0
gzipping man pages under /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0/lib
patching script interpreter paths in /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0
checking for references to /build in /nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0...
/nix/store/zyck5885f92s84sc9jvzl8qk1jy0x22y-libpipeline-1.5.0
```
