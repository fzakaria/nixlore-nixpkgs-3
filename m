From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.10.1-1-c -> 2.11-c
Date: Thu, 03 May 2018 12:27:49 +0000
Message-ID: <39749.c386278566@nixpkgs.nixlore.dev>
In-Reply-To: <39749@nixpkgs.nixlore.dev>
References: <39749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39749#issuecomment-386278566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39749&attempt_id=5ef4752c-6cdc-4dac-8bab-d9f2114e5cdf)

Attempted: i3lock-color

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c
shrinking /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c/bin/i3lock-color
gzipping man pages under /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c/bin
patching script interpreter paths in /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c
checking for references to /build in /nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c...
/nix/store/plpziqw54mjlnaaq27xnhrphp8ky648w-i3lock-color-2.11-c
```
