From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.typing-booster-unwrapped: 2.1.2 -> 2.1.3
Date: Sat, 10 Nov 2018 00:18:34 +0000
Message-ID: <50090.c437534995@nixpkgs.nixlore.dev>
In-Reply-To: <50090@nixpkgs.nixlore.dev>
References: <50090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50090#issuecomment-437534995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50090&attempt_id=c4dab470-f936-4fea-8296-58d2f1d5e366)

Attempted: ibus-engines.typing-booster-unwrapped

Partial log (click to expand)
```
Wrapping program /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/libexec/ibus-engine-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/libexec  /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/bin
patching script interpreter paths in /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3
/nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3...
/nix/store/gq5r93cl73qf6h6sbdl6ssxksgq7s1r5-ibus-typing-booster-2.1.3
```
