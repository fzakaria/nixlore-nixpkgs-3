From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Wed, 20 Jun 2018 19:23:18 +0000
Message-ID: <42150.c398866872@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-398866872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=945b8485-26bf-4b53-804f-d65de1b83c7f)

Attempted: libgcrypt

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2sf48yjw96s97m3qd83wl0rn5c35fzhb-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/2sf48yjw96s97m3qd83wl0rn5c35fzhb-libgcrypt-1.8.3-dev
/nix/store/2sf48yjw96s97m3qd83wl0rn5c35fzhb-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2sf48yjw96s97m3qd83wl0rn5c35fzhb-libgcrypt-1.8.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gyckdcc27rs8p0w4wm3v3mkmkl85c6mm-libgcrypt-1.8.3-info
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gyckdcc27rs8p0w4wm3v3mkmkl85c6mm-libgcrypt-1.8.3-info
checking for references to /build in /nix/store/gyckdcc27rs8p0w4wm3v3mkmkl85c6mm-libgcrypt-1.8.3-info...
/nix/store/nvr35mb53fcb6q7yxrp56a48sd2jfqr1-libgcrypt-1.8.3
```
