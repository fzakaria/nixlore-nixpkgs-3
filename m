From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motion: 4.1.1 -> 4.2
Date: Wed, 14 Nov 2018 17:56:21 +0000
Message-ID: <50339.c438757029@nixpkgs.nixlore.dev>
In-Reply-To: <50339@nixpkgs.nixlore.dev>
References: <50339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50339#issuecomment-438757029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50339&attempt_id=27cc914c-73eb-4e53-921b-d1a5eb28c96b)

Attempted: motion

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2
shrinking /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2/bin/motion
gzipping man pages under /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2/bin
patching script interpreter paths in /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2
/nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2/share/motion/examples/motion.init-FreeBSD.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2/share/motion/examples/motion.init-Debian: interpreter directive changed from " /bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2...
/nix/store/iaz06j16vfnwymfa43sqv87khwx7y4ca-motion-4.2
```
