From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: 1.38.2 -> 1.39.0
Date: Tue, 27 Feb 2018 02:48:14 +0000
Message-ID: <35700.c368728539@nixpkgs.nixlore.dev>
In-Reply-To: <35700@nixpkgs.nixlore.dev>
References: <35700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35700#issuecomment-368728539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35700&attempt_id=5d53273d-05b0-4037-b5b5-96e62ce02c32)

Partial log (click to expand)
```
shrinking /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/lib/libgsmsd.so.8.1.39.0
shrinking /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/lib/libGammu.so.8.1.39.0
gzipping man pages under /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/lib  /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/bin
patching script interpreter paths in /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0
/nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/bin/jadmaker: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0/bin/gammu-config: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0...
/nix/store/71m6vbpivn3xmwfda6fbnb7vbasbqfi2-gammu-1.39.0
```
