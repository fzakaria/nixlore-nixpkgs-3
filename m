From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.8.0 -> 0.8.3
Date: Tue, 03 Apr 2018 00:08:19 +0000
Message-ID: <35225.c378086590@nixpkgs.nixlore.dev>
In-Reply-To: <35225@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225#issuecomment-378086590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35225&attempt_id=ce6d891d-b535-4aef-910a-9e1fb11bc3b1)

Attempted: pijul

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/.fingerprint'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3
shrinking /nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3/bin/pijul
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3/bin
patching script interpreter paths in /nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3
checking for references to /build in /nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3...
/nix/store/yw7yc543jc09zzs4xcc8s9g864c00xsi-pijul-0.8.3
```
