From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skarnet software: Rename attributes & split outputs
Date: Mon, 23 Jul 2018 19:18:06 +0000
Message-ID: <43980.c407170596@nixpkgs.nixlore.dev>
In-Reply-To: <43980@nixpkgs.nixlore.dev>
References: <43980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43980#issuecomment-407170596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43980&attempt_id=ba730c92-6ec6-4346-b86b-6188d62f21e1)

Attempted: s6Dns, s6Networking, s6PortableUtils, s6LinuxUtils

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zqyi4r2aw7h40fvff91dd9qj3l0gvc2d-s6-networking-2.3.0.2-doc
checking for references to /build in /nix/store/zqyi4r2aw7h40fvff91dd9qj3l0gvc2d-s6-networking-2.3.0.2-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/gfs8z9q1mcyyippx4x300cznlkydw8hk-s6-networking-2.3.0.2
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gfs8z9q1mcyyippx4x300cznlkydw8hk-s6-networking-2.3.0.2
checking for references to /build in /nix/store/gfs8z9q1mcyyippx4x300cznlkydw8hk-s6-networking-2.3.0.2...
/nix/store/knr8hynzap662f08aas8a8ivp2f0y91z-s6-dns-2.2.0.1-bin
/nix/store/k3aa7zlk79kx8zgic8xxszq9y0kk2cv9-s6-networking-2.3.0.2-bin
/nix/store/5lqg3z23x9rvdfkb0cnv638iwhfc2dxj-s6-portable-utils-2.2.1.1-bin
/nix/store/vjlprnlr00d2x6vd4izx63r1hiwncn84-s6-linux-utils-2.4.0.2-bin
```
