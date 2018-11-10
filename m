From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.2.5 -> 1.2.6
Date: Sat, 10 Nov 2018 06:51:38 +0000
Message-ID: <50132.c437563261@nixpkgs.nixlore.dev>
In-Reply-To: <50132@nixpkgs.nixlore.dev>
References: <50132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50132#issuecomment-437563261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50132&attempt_id=5d466ed2-b18b-45f9-b3fe-aca9d0bce3f5)

Attempted: fwup

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6
shrinking /nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6/bin/fwup
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6/bin
patching script interpreter paths in /nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6
/nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6/bin/img2fwup: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6...
/nix/store/f0x7kp52i8skjw4jvn31gciyj9sy9m4w-fwup-1.2.6
```
