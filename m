From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtv: 1.21.0 -> 1.22.1
Date: Thu, 15 Mar 2018 12:40:51 +0000
Message-ID: <37098.c373362340@nixpkgs.nixlore.dev>
In-Reply-To: <37098@nixpkgs.nixlore.dev>
References: <37098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37098#issuecomment-373362340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37098&attempt_id=c217d26b-60fa-40b2-a38a-d44809d2da4c)

Attempted: rtv

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1
gzipping man pages under /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1/lib  /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1/bin
patching script interpreter paths in /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1
checking for references to /build in /nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1...
wrapping `/nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1/bin/rtv'...
/nix/store/cdrj9mq20cm8hxw4xg7l0mj2jbzab8lf-rtv-1.22.1
```
