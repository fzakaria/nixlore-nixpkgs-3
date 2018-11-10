From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: 3.0.0 -> 3.0.1
Date: Sat, 10 Nov 2018 14:28:37 +0000
Message-ID: <50174.c437587685@nixpkgs.nixlore.dev>
In-Reply-To: <50174@nixpkgs.nixlore.dev>
References: <50174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50174#issuecomment-437587685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50174&attempt_id=c2300360-78ad-47f9-a8ae-20a416dc6f83)

Attempted: radare2

Partial log (click to expand)
```
shrinking /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/lib/libr_socket.so.3.0.1
shrinking /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/lib/libr_crypto.so.3.0.1
shrinking /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/lib/libr_hash.so.3.0.1
shrinking /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/lib/libr_util.so.3.0.1
gzipping man pages under /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/lib  /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/bin
patching script interpreter paths in /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1
/nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1/bin/r2pm: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2xfyzc8x4rr45iwa7y1hghj5g6p97izr-radare2-3.0.1...
```
