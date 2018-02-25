From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: use devel version with slog fix
Date: Sun, 25 Feb 2018 14:43:23 +0000
Message-ID: <35507.c368314847@nixpkgs.nixlore.dev>
In-Reply-To: <35507@nixpkgs.nixlore.dev>
References: <35507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35507#issuecomment-368314847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35507&attempt_id=eef282dd-5ff8-4ee3-95bc-04b72c5d3b87)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel
shrinking /nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel/bin/geckodriver
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel/bin
patching script interpreter paths in /nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel
checking for references to /build in /nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel...
/nix/store/xnqk300jnvcqv7vp98f7zgv9h2jiar72-geckodriver-0.19.x-devel
```
