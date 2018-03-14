From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gucharmap: 10.0.3 -> 10.0.4
Date: Wed, 14 Mar 2018 18:31:58 +0000
Message-ID: <37001.c373129059@nixpkgs.nixlore.dev>
In-Reply-To: <37001@nixpkgs.nixlore.dev>
References: <37001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37001#issuecomment-373129059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37001&attempt_id=3724b232-14b2-4660-ba18-86d6d6198197)

Attempted: gucharmap

Partial log (click to expand)
```
Wrapping program /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/bin/charmap
Wrapping program /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/bin/gucharmap
shrinking RPATHs of ELF executables and libraries in /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4
shrinking /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/bin/.gucharmap-wrapped
shrinking /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/lib/libgucharmap_2_90.so.7.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/lib  /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4/bin
patching script interpreter paths in /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4
checking for references to /build in /nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4...
/nix/store/w3szx08fz3arryd0jhimj84y3bg62330-gucharmap-10.0.4
```
