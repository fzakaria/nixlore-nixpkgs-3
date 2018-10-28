From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: minor refactor
Date: Sun, 28 Oct 2018 15:48:43 +0000
Message-ID: <49329.c433717052@nixpkgs.nixlore.dev>
In-Reply-To: <49329@nixpkgs.nixlore.dev>
References: <49329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49329#issuecomment-433717052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49329&attempt_id=1607d2ec-97d4-40b4-a96f-ac83d4a039ed)

Attempted: fmt

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ss6cfy0cd8zfxi17x8nxzcx78n2kqjdk-fmt-5.2.1/lib
patching script interpreter paths in /nix/store/ss6cfy0cd8zfxi17x8nxzcx78n2kqjdk-fmt-5.2.1
checking for references to /build in /nix/store/ss6cfy0cd8zfxi17x8nxzcx78n2kqjdk-fmt-5.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/cz6gnpg2b0jy4bag2rz6cdkfrwm9v5nk-fmt-5.2.1-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cz6gnpg2b0jy4bag2rz6cdkfrwm9v5nk-fmt-5.2.1-dev/lib
patching script interpreter paths in /nix/store/cz6gnpg2b0jy4bag2rz6cdkfrwm9v5nk-fmt-5.2.1-dev
checking for references to /build in /nix/store/cz6gnpg2b0jy4bag2rz6cdkfrwm9v5nk-fmt-5.2.1-dev...
/nix/store/ss6cfy0cd8zfxi17x8nxzcx78n2kqjdk-fmt-5.2.1
```
