From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bunny: init at 1.1
Date: Tue, 28 Aug 2018 21:15:39 +0000
Message-ID: <45714.c416743209@nixpkgs.nixlore.dev>
In-Reply-To: <45714@nixpkgs.nixlore.dev>
References: <45714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45714#issuecomment-416743209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45714&attempt_id=f506f214-1cec-4d1f-a9ab-78541f5718d4)

Attempted: bunny

Partial log (click to expand)
```
cp -r src/backend \
        "//nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1/share/bunny/"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1/bin
patching script interpreter paths in /nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1
/nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1/bin/bunny: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1...
/nix/store/h57vldccm3swqv6kxxhfdfidrjqikn0f-bunny-1.1
```
