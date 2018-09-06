From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: revert last update
Date: Thu, 06 Sep 2018 13:11:41 +0000
Message-ID: <46151.c419087539@nixpkgs.nixlore.dev>
In-Reply-To: <46151@nixpkgs.nixlore.dev>
References: <46151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46151#issuecomment-419087539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46151&attempt_id=55ffd05e-6e8b-4561-8066-3556df59de1f)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jg0w7p6vrvx3hjn4yn2gjs48fhxf94i2-cryptsetup-2.0.3-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg0w7p6vrvx3hjn4yn2gjs48fhxf94i2-cryptsetup-2.0.3-dev/lib
patching script interpreter paths in /nix/store/jg0w7p6vrvx3hjn4yn2gjs48fhxf94i2-cryptsetup-2.0.3-dev
checking for references to /build in /nix/store/jg0w7p6vrvx3hjn4yn2gjs48fhxf94i2-cryptsetup-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2crpk8cmzgciv7s9p5422ar1s4q5j862-cryptsetup-2.0.3-man
gzipping man pages under /nix/store/2crpk8cmzgciv7s9p5422ar1s4q5j862-cryptsetup-2.0.3-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2crpk8cmzgciv7s9p5422ar1s4q5j862-cryptsetup-2.0.3-man
checking for references to /build in /nix/store/2crpk8cmzgciv7s9p5422ar1s4q5j862-cryptsetup-2.0.3-man...
```
