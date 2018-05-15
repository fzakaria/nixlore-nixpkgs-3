From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: 2.9.4 -> 2.9.7
Date: Tue, 15 May 2018 18:46:09 +0000
Message-ID: <40562.c389272784@nixpkgs.nixlore.dev>
In-Reply-To: <40562@nixpkgs.nixlore.dev>
References: <40562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40562#issuecomment-389272784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40562&attempt_id=2373a395-571b-4903-80c1-250ddfef8497)

Attempted: nano

Partial log (click to expand)
```
shrinking /nix/store/ms0ascfj462rfgcdiipnmkgcbbip67fb-nano-2.9.7/bin/nano
gzipping man pages under /nix/store/ms0ascfj462rfgcdiipnmkgcbbip67fb-nano-2.9.7/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ms0ascfj462rfgcdiipnmkgcbbip67fb-nano-2.9.7/bin
patching script interpreter paths in /nix/store/ms0ascfj462rfgcdiipnmkgcbbip67fb-nano-2.9.7
checking for references to /build in /nix/store/ms0ascfj462rfgcdiipnmkgcbbip67fb-nano-2.9.7...
shrinking RPATHs of ELF executables and libraries in /nix/store/i7w9jy63mpm001rh84r6790jsm1hf2r9-nano-2.9.7-info
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i7w9jy63mpm001rh84r6790jsm1hf2r9-nano-2.9.7-info
checking for references to /build in /nix/store/i7w9jy63mpm001rh84r6790jsm1hf2r9-nano-2.9.7-info...
```
