From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gucci: init at 0.1.0
Date: Wed, 07 Nov 2018 08:14:51 +0000
Message-ID: <49813.c436540161@nixpkgs.nixlore.dev>
In-Reply-To: <49813@nixpkgs.nixlore.dev>
References: <49813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49813#issuecomment-436540161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49813&attempt_id=6f627109-1360-42f2-80e8-da9fed79be23)

Attempted: gucci

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin
shrinking /nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin/bin/gucci
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin/bin
patching script interpreter paths in /nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin
checking for references to /build in /nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin...
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/rxywxxazqa31rci7yksppy2qlcnbyll7-gucci-0.1.0-bin
```
