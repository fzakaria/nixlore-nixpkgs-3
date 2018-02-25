From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.1.2 -> 0.1.3
Date: Sun, 25 Feb 2018 10:50:43 +0000
Message-ID: <35526.c368299680@nixpkgs.nixlore.dev>
In-Reply-To: <35526@nixpkgs.nixlore.dev>
References: <35526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35526#issuecomment-368299680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35526&attempt_id=6a98ca57-23e3-4757-a5c8-01f5b00ca5d9)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3
shrinking /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3/bin/sit
shrinking /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3/bin/sit-web
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3/bin
patching script interpreter paths in /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3
checking for references to /build in /nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3...
/nix/store/47k6azs7g5s2rn172g20r0jxrvsm12gg-sit-0.1.3
```
