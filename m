From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.90 -> 2.4.91
Date: Sat, 31 Mar 2018 13:11:57 +0000
Message-ID: <38217.c377692083@nixpkgs.nixlore.dev>
In-Reply-To: <38217@nixpkgs.nixlore.dev>
References: <38217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38217#issuecomment-377692083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38217&attempt_id=f9320d97-37b0-4cbd-b42a-99cb1bcb75d0)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin/vbltest
shrinking /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin/modeprint
shrinking /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin/kms-universal-planes
shrinking /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin/modetest
shrinking /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin/kmstest
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin/bin
patching script interpreter paths in /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin
checking for references to /tmp/nix-build-libdrm-2.4.91.drv-0 in /nix/store/03bnymw3dsla7x5sk2ak1s0f2hhbm2gi-libdrm-2.4.91-bin...
/nix/store/rff4bpz0j9w5fgxsd5qq1vdv5wpdlwxy-libdrm-2.4.91
```
