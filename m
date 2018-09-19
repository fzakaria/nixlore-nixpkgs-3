From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Wed, 19 Sep 2018 13:04:16 +0000
Message-ID: <46888.c422794895@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-422794895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=b3b4ce0f-a1d6-4a30-9f6c-46298e0133ff)

Attempted: llvm-manpages

Partial log (click to expand)
```
-- Installing: /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2/share/man/man1/llvm-build.1
-- Installing: /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2/share/man/man1/lit.1
make: Leaving directory '/build/llvm/build/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2
gzipping man pages under /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2
checking for references to /build in /nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2...
/nix/store/d1b4ifpvvql8xcmgbafw1wdcz0mkhnid-llvm-manpages-5.0.2
```
