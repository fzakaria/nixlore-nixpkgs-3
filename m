From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 2.1.24 -> 2.1.29
Date: Sun, 14 Oct 2018 12:34:26 +0000
Message-ID: <48396.c429622805@nixpkgs.nixlore.dev>
In-Reply-To: <48396@nixpkgs.nixlore.dev>
References: <48396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48396#issuecomment-429622805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48396&attempt_id=4199ea7c-85d6-4215-b8ab-ade0c89f247e)

Attempted: mailman

Partial log (click to expand)
```
shrinking /nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/mail/mailman
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/bin
patching script interpreter paths in /nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29
/nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/tests/onebounce.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
/nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/tests/fblast.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
/nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/bin/msgfmt.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python"
/nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29/scripts/mailman: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29...
/nix/store/m4vcylp8lb95i6vxrcwm8vnw4cga25mq-mailman-2.1.29
```
