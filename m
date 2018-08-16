From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.23.0 -> 1.24.0
Date: Thu, 16 Aug 2018 21:02:55 +0000
Message-ID: <45153.c413683928@nixpkgs.nixlore.dev>
In-Reply-To: <45153@nixpkgs.nixlore.dev>
References: <45153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45153#issuecomment-413683928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45153&attempt_id=9d00dc6a-0e73-4e3b-ad34-011c63dc79ee)

Attempted: rtv

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0
gzipping man pages under /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0/lib  /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0/bin
patching script interpreter paths in /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0
checking for references to /build in /nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0...
wrapping `/nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0/bin/rtv'...
/nix/store/f5mi093rdds864mc8pkcpwzrc4fdr9pc-rtv-1.24.0
```
