From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.2 -> 2.4.3
Date: Thu, 08 Nov 2018 20:58:56 +0000
Message-ID: <49942.c437153506@nixpkgs.nixlore.dev>
In-Reply-To: <49942@nixpkgs.nixlore.dev>
References: <49942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49942#issuecomment-437153506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49942&attempt_id=600235bc-4aa0-4b98-b00a-2be729e00186)

Attempted: smcroute

Partial log (click to expand)
```
shrinking /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/sbin/smcroutectl
shrinking /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/sbin/smcrouted
gzipping man pages under /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/lib  /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/sbin
patching script interpreter paths in /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3
/nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/sbin/smcroute: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3...
moving /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/sbin/* to /nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3/bin
/nix/store/vriaws1b7g16r0pw8lba7gnl8pgymghz-smcroute-2.4.3
```
