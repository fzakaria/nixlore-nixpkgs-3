From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccnet: 6.1.7 -> 6.1.8
Date: Mon, 14 May 2018 12:33:21 +0000
Message-ID: <40495.c388800493@nixpkgs.nixlore.dev>
In-Reply-To: <40495@nixpkgs.nixlore.dev>
References: <40495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40495#issuecomment-388800493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40495&attempt_id=73130f7a-5315-4013-9c2c-3d65ac5861f3)

Attempted: ccnet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8
shrinking /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8/lib/libccnet.so.0.0.0
shrinking /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8/bin/ccnet
shrinking /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8/bin/ccnet-init
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8/lib  /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8/bin
patching script interpreter paths in /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8
checking for references to /build in /nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8...
/nix/store/k21v52qac99ppn2ba80ywki05cv6m65r-ccnet-6.1.8
```
