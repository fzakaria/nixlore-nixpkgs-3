From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.32.2 -> 0.62.0
Date: Thu, 06 Sep 2018 11:23:02 +0000
Message-ID: <46138.c419058837@nixpkgs.nixlore.dev>
In-Reply-To: <46138@nixpkgs.nixlore.dev>
References: <46138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46138#issuecomment-419058837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46138&attempt_id=be9396cf-2190-4dcd-8cf1-901b11d75a31)

Attempted: habitat

Partial log (click to expand)
```
Running cargo test
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0
shrinking /nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0/bin/hab
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0/bin
patching script interpreter paths in /nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0
checking for references to /build in /nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0...
/nix/store/vvmcb1i8bz3rfvs5q9b7q428l5q99sa5-habitat-0.62.0
```
