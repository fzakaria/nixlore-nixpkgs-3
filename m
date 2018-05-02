From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robo3t: add libGL
Date: Wed, 02 May 2018 19:39:26 +0000
Message-ID: <39818.c386096084@nixpkgs.nixlore.dev>
In-Reply-To: <39818@nixpkgs.nixlore.dev>
References: <39818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39818#issuecomment-386096084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39818&attempt_id=2ec52118-feb4-4d88-b76b-08d730f9d2a8)

Attempted: robo3t

Partial log (click to expand)
```
shrinking /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib/robo3t/lib/libicui18n.so.56.1
shrinking /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib/robo3t/lib/libicuuc.so.56.1
shrinking /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib/robo3t/lib/libssl.so.1.0.0
shrinking /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib/robo3t/lib/libstdc++.so.6.0.22
shrinking /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib/robo3t/lib/platforms/libqxcb.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/lib  /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1/bin
patching script interpreter paths in /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1
checking for references to /build in /nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1...
/nix/store/w705v3p3zch0swsyqg6bw0axi8dxll10-robo3t-1.1.1
```
