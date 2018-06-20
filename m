From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.7.1 -> 1.8.1
Date: Wed, 20 Jun 2018 12:10:26 +0000
Message-ID: <42299.c398726706@nixpkgs.nixlore.dev>
In-Reply-To: <42299@nixpkgs.nixlore.dev>
References: <42299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42299#issuecomment-398726706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42299&attempt_id=80e57a97-3429-480a-97a2-3ea538620d18)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v3fyzlbs8k9m8glhi5p5srzqh42c4s9v-gopass-1.8.1-bin/bin
patching script interpreter paths in /nix/store/v3fyzlbs8k9m8glhi5p5srzqh42c4s9v-gopass-1.8.1-bin
checking for references to /build in /nix/store/v3fyzlbs8k9m8glhi5p5srzqh42c4s9v-gopass-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/m6bhwilcvqwrp3n3n4crvlf8crd6190z-gopass-1.8.1
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m6bhwilcvqwrp3n3n4crvlf8crd6190z-gopass-1.8.1
/nix/store/m6bhwilcvqwrp3n3n4crvlf8crd6190z-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
/nix/store/m6bhwilcvqwrp3n3n4crvlf8crd6190z-gopass-1.8.1/share/go/src/github.com/gopasspw/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/m6bhwilcvqwrp3n3n4crvlf8crd6190z-gopass-1.8.1...
/nix/store/v3fyzlbs8k9m8glhi5p5srzqh42c4s9v-gopass-1.8.1-bin
```
