From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsv: 0.12.2 -> 0.13.0
Date: Sat, 12 May 2018 21:17:05 +0000
Message-ID: <40408.c388583546@nixpkgs.nixlore.dev>
In-Reply-To: <40408@nixpkgs.nixlore.dev>
References: <40408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40408#issuecomment-388583546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40408&attempt_id=6d104b01-5d5e-4d24-98cb-e6c99c400396)

Attempted: xsv

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0
shrinking /nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0/bin/xsv
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0/bin
patching script interpreter paths in /nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0
checking for references to /build in /nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0...
/nix/store/8rmijl2mmmhkv6xv7z1bz91ckfm2q9fi-xsv-0.13.0
```
