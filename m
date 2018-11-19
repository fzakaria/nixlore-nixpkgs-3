From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 2.0.8 -> 2.1.6; parity-beta: 2.1.3 -> 2.2.1
Date: Mon, 19 Nov 2018 11:56:39 +0000
Message-ID: <50704.c439869019@nixpkgs.nixlore.dev>
In-Reply-To: <50704@nixpkgs.nixlore.dev>
References: <50704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50704#issuecomment-439869019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50704&attempt_id=415d93d3-583b-4309-b4a4-bf15c62d2476)

Attempted: parity

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 51m 54s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6
shrinking /nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6/bin/parity
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6/bin
patching script interpreter paths in /nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6
checking for references to /build in /nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6...
/nix/store/0aph4ld4jmp7mb7pmbn36n21c5v080wm-parity-2.1.6
```
