From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shc: 3.9.6 -> 4.0.0
Date: Sun, 18 Nov 2018 09:18:54 +0000
Message-ID: <50565.c439678623@nixpkgs.nixlore.dev>
In-Reply-To: <50565@nixpkgs.nixlore.dev>
References: <50565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50565#issuecomment-439678623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50565&attempt_id=85ef572a-00f6-48fd-8052-2cdfc080c382)

Attempted: shc

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0
shrinking /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0/bin/shc
gzipping man pages under /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0/bin
patching script interpreter paths in /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0
checking for references to /build in /nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0...
/nix/store/yb6glcxwjbw43xh8frzpqig3bsvbjw08-shc-4.0.0
```
