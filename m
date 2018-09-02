From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Sun, 02 Sep 2018 12:47:48 +0000
Message-ID: <44978.c417928499@nixpkgs.nixlore.dev>
In-Reply-To: <44978@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#issuecomment-417928499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44978&attempt_id=4db2402b-d272-4ceb-af11-46c44b0bf95e)

Attempted: cargo-download

Partial log (click to expand)
```

installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1
shrinking /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1/bin/cargo-download
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1/lib  /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1/bin
patching script interpreter paths in /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1
checking for references to /build in /nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1...
/nix/store/d3wnj2z5yplgxncwwvyfbbchakcij89p-rust_cargo-download-0.1.1
```
