From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Tue, 04 Sep 2018 09:48:25 +0000
Message-ID: <44978.c418307824@nixpkgs.nixlore.dev>
In-Reply-To: <44978@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#issuecomment-418307824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44978&attempt_id=91db4968-f2fe-4857-88a2-ecb8ba6dcc7a)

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
