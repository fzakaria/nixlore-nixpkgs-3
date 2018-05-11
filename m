From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.91 -> 2.4.92
Date: Fri, 11 May 2018 13:47:11 +0000
Message-ID: <40348.c388368591@nixpkgs.nixlore.dev>
In-Reply-To: <40348@nixpkgs.nixlore.dev>
References: <40348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40348#issuecomment-388368591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40348&attempt_id=25c6577f-a30e-41cb-808f-ed4a5d7ec7f4)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin/modeprint
shrinking /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin/proptest
shrinking /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin/modetest
shrinking /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin/vbltest
shrinking /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin/kmstest
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin/bin
patching script interpreter paths in /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin
checking for references to /build in /nix/store/k07grxyfdhnm1za57kk8zm55hydz5mwz-libdrm-2.4.92-bin...
/nix/store/9n9nnxcq129pwmynmbpsb2h86w6aafkr-libdrm-2.4.92
```
