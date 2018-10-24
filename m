From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.18.0 -> 0.19.0
Date: Wed, 24 Oct 2018 08:58:57 +0000
Message-ID: <48813.c432573892@nixpkgs.nixlore.dev>
In-Reply-To: <48813@nixpkgs.nixlore.dev>
References: <48813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48813#issuecomment-432573892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48813&attempt_id=c0062cd0-78f7-4dda-9a9e-f90cda0d5934)

Attempted: opensc

Partial log (click to expand)
```
shrinking /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/bin/openpgp-tool
shrinking /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/bin/sc-hsm-tool
shrinking /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/bin/pkcs11-tool
shrinking /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/bin/iasecc-tool
gzipping man pages under /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/lib  /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0/bin
patching script interpreter paths in /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0
checking for references to /build in /nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0...
/nix/store/bxv64gf1iyhr237s0kfw22bj4k3kh2di-opensc-0.19.0
```
