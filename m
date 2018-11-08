From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: 1.31 -> 1.32
Date: Thu, 08 Nov 2018 20:37:06 +0000
Message-ID: <49939.c437146888@nixpkgs.nixlore.dev>
In-Reply-To: <49939@nixpkgs.nixlore.dev>
References: <49939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49939#issuecomment-437146888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49939&attempt_id=87d5df6e-c5ce-4b35-802a-aeda93265f21)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32
shrinking /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32/bin/tio
gzipping man pages under /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32/bin
patching script interpreter paths in /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32
checking for references to /build in /nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32...
/nix/store/jzdial8ka5ckq704vnmmkpf2vq49xj57-tio-1.32
```
