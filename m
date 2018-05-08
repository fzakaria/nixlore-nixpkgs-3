From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: init at 0.5.3
Date: Tue, 08 May 2018 01:51:59 +0000
Message-ID: <40159.c387259435@nixpkgs.nixlore.dev>
In-Reply-To: <40159@nixpkgs.nixlore.dev>
References: <40159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40159#issuecomment-387259435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40159&attempt_id=c22d8e9e-f6e5-4214-9ef6-4f97818589dd)

Attempted: cargo-fuzz

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3
shrinking /nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3/bin/cargo-fuzz
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3/bin
patching script interpreter paths in /nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3
checking for references to /build in /nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3...
/nix/store/13m07df1laxg78wds1h9jvh2s8bk6gn1-cargo-fuzz-0.5.3
```
