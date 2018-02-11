From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.2.0 -> 6.3.0
Date: Sun, 11 Feb 2018 00:00:24 +0000
Message-ID: <34820.c364706405@nixpkgs.nixlore.dev>
In-Reply-To: <34820@nixpkgs.nixlore.dev>
References: <34820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34820#issuecomment-364706405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34820&attempt_id=6b5203ae-2e62-46bc-a248-1203eb0dabae)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0/man to /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0
shrinking /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0/bin/fd
gzipping man pages under /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0/bin
patching script interpreter paths in /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0
checking for references to /build in /nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0...
/nix/store/f23pybyfaxkzh4v9076ia31hy19d4qs4-fd-6.3.0
```
