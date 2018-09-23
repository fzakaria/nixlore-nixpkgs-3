From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:20:53 +0000
Message-ID: <47219.c423816072@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423816072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=ceb70cab-b271-48f6-b395-cbf0f1f61bc5)

Attempted: xorg.libxcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/4n0llh1jymnkc2yhr3xj21sr1qv8h041-libxcb-1.13-man
gzipping man pages under /nix/store/4n0llh1jymnkc2yhr3xj21sr1qv8h041-libxcb-1.13-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4n0llh1jymnkc2yhr3xj21sr1qv8h041-libxcb-1.13-man
checking for references to /build in /nix/store/4n0llh1jymnkc2yhr3xj21sr1qv8h041-libxcb-1.13-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/qgv94zb6w4balmvfzvrrwvacflylp986-libxcb-1.13-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qgv94zb6w4balmvfzvrrwvacflylp986-libxcb-1.13-doc
checking for references to /build in /nix/store/qgv94zb6w4balmvfzvrrwvacflylp986-libxcb-1.13-doc...
/nix/store/zkfspkaf1svj1122bg24yxah52rpf7pi-libxcb-1.13
```
