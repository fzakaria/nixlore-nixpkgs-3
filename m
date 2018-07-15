From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs-tools: init at 20171221
Date: Sun, 15 Jul 2018 18:59:47 +0000
Message-ID: <43542.c405110777@nixpkgs.nixlore.dev>
In-Reply-To: <43542@nixpkgs.nixlore.dev>
References: <43542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43542#issuecomment-405110777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43542&attempt_id=d8a117d8-cc9a-422d-9442-ebc6334712dd)

Attempted: mergerfs-tools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin
patching script interpreter paths in /nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/.mergerfs.mktrash-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/.mergerfs.dup-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/.mergerfs.balance-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/mergerfs.ctl: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/mergerfs.dedup: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221/bin/mergerfs.fsck: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bypq8sfxwrzn5c9zpa03vif4vb8ly2kk-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221...
/nix/store/z0w40jlxalbxwwvp9srxgqpxg8vq7z03-mergerfs-tools-20171221
```
