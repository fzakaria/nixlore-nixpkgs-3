From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.8 -> 0.1.9
Date: Sat, 15 Sep 2018 19:36:23 +0000
Message-ID: <46714.c421622514@nixpkgs.nixlore.dev>
In-Reply-To: <46714@nixpkgs.nixlore.dev>
References: <46714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46714#issuecomment-421622514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46714&attempt_id=6f187710-1f6d-425f-80f9-12549dd477cd)

Attempted: tectonic

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 4m 56.23s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9
shrinking /nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9/bin/tectonic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9/bin
patching script interpreter paths in /nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9
checking for references to /build in /nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9...
/nix/store/pnjyl3kc6f7nshvbva8a7x61mjq9na0d-tectonic-0.1.9
```
