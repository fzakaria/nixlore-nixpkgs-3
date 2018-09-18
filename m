From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-typing-booster: init at 2.1.1
Date: Tue, 18 Sep 2018 09:49:19 +0000
Message-ID: <46779.c422329431@nixpkgs.nixlore.dev>
In-Reply-To: <46779@nixpkgs.nixlore.dev>
References: <46779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46779#issuecomment-422329431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46779&attempt_id=4afdd179-66f9-472a-b1d3-33bf5e397566)

Attempted: ibus-engines.typing-booster

Partial log (click to expand)
```
Wrapping program /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/libexec/ibus-engine-typing-booster
shrinking RPATHs of ELF executables and libraries in /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/libexec  /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/bin
patching script interpreter paths in /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1
/nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/libexec/.ibus-engine-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/libexec/.ibus-setup-typing-booster-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1/bin/.emoji-picker-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1...
/nix/store/r5ib077yjmqkxqc3259acankrqldnjhg-ibus-typing-booster-2.1.1
```
