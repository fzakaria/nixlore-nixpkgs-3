From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.93 -> 2.4.94
Date: Fri, 07 Sep 2018 02:03:06 +0000
Message-ID: <46259.c419296834@nixpkgs.nixlore.dev>
In-Reply-To: <46259@nixpkgs.nixlore.dev>
References: <46259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46259#issuecomment-419296834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46259&attempt_id=91458d44-50cc-4834-b38a-58e470382869)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin/modetest
shrinking /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin/proptest
shrinking /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin/modeprint
shrinking /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin/kms-universal-planes
shrinking /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin/kms-steal-crtc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin/bin
patching script interpreter paths in /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin
checking for references to /build in /nix/store/9fchg4ardza0jyws1krav0x66m0r8dmw-libdrm-2.4.94-bin...
/nix/store/a9kbb4zr98gagxp1z7y62n0nb211g28p-libdrm-2.4.94
```
