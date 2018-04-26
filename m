From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Thu, 26 Apr 2018 18:43:33 +0000
Message-ID: <39111.c384749437@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-384749437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=f8efbb7a-ba42-4538-a6cf-ff1a3633f17a)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6
shrinking /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6/bin/parity
shrinking /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6/bin/librlp_derive.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6/bin
patching script interpreter paths in /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6
checking for references to /build in /nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6...
/nix/store/v2g271r70wlv6q1szac1az4vqfl1g2b6-parity-1.9.6
/nix/store/jkg3fph73s4ycjz5fwmk7566ccx16j4v-parity-1.10.1
```
