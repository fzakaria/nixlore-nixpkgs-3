From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.73 -> 1.0.74
Date: Thu, 08 Nov 2018 19:15:41 +0000
Message-ID: <49932.c437121531@nixpkgs.nixlore.dev>
In-Reply-To: <49932@nixpkgs.nixlore.dev>
References: <49932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49932#issuecomment-437121531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49932&attempt_id=aa96f035-d93c-4621-a7ee-4f5278ac4085)

Attempted: tgt

Partial log (click to expand)
```
shrinking /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/sbin/tgtadm
shrinking /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/sbin/tgtd
gzipping man pages under /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/sbin
patching script interpreter paths in /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74
/nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/sbin/tgt-setup-lun: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74...
moving /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/sbin/* to /nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74/bin
/nix/store/g9m6gxl7ymmj7h70xir2x98j5b7398bj-tgt-1.0.74
```
