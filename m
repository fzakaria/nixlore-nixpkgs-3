From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.7 -> 0.4.9
Date: Mon, 19 Nov 2018 11:19:24 +0000
Message-ID: <50706.c439859214@nixpkgs.nixlore.dev>
In-Reply-To: <50706@nixpkgs.nixlore.dev>
References: <50706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50706#issuecomment-439859214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50706&attempt_id=d0e85e11-22a4-4f80-af0c-6b4ef7d81586)

Attempted: libp11

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9
shrinking /nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9/nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9/lib/libp11.so.2.5.1
shrinking /nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9/nix/store/ra2kcrzvp2hmsvmq82kma077h19yx0hr-openssl-1.0.2p/lib/engines/pkcs11.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9
checking for references to /build in /nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9...
/nix/store/zzblady950mblkss54ps16g72bv2qmks-libp11-0.4.9
```
