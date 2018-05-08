From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: init at 0.5.3
Date: Tue, 08 May 2018 01:50:10 +0000
Message-ID: <40159.c387259157@nixpkgs.nixlore.dev>
In-Reply-To: <40159@nixpkgs.nixlore.dev>
References: <40159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40159#issuecomment-387259157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40159&attempt_id=86734228-3660-436a-9e02-4b860cf98e23)

Attempted: cargo-fuzz

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/.fingerprint'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3
shrinking /nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3/bin/cargo-fuzz
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3/bin
patching script interpreter paths in /nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3
checking for references to /build in /nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3...
/nix/store/wv3k53qbyfp476a5jpzi91h71y7yfdh1-cargo-fuzz-0.5.3
```
