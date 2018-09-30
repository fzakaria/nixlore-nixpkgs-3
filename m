From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.8.2 -> 1.8.3
Date: Sun, 30 Sep 2018 05:26:28 +0000
Message-ID: <47547.c425695746@nixpkgs.nixlore.dev>
In-Reply-To: <47547@nixpkgs.nixlore.dev>
References: <47547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47547#issuecomment-425695746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47547&attempt_id=eea89530-418f-4980-bfb8-bea138a615a2)

Attempted: lz4

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a05pa9n714yf9wdwynhyl05gnl46y59d-lz4-1.8.3/lib  /nix/store/a05pa9n714yf9wdwynhyl05gnl46y59d-lz4-1.8.3/bin
patching script interpreter paths in /nix/store/a05pa9n714yf9wdwynhyl05gnl46y59d-lz4-1.8.3
checking for references to /build in /nix/store/a05pa9n714yf9wdwynhyl05gnl46y59d-lz4-1.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/bg29f398k2h62jny631b03v5qvyw5lxy-lz4-1.8.3-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bg29f398k2h62jny631b03v5qvyw5lxy-lz4-1.8.3-dev/lib
patching script interpreter paths in /nix/store/bg29f398k2h62jny631b03v5qvyw5lxy-lz4-1.8.3-dev
checking for references to /build in /nix/store/bg29f398k2h62jny631b03v5qvyw5lxy-lz4-1.8.3-dev...
/nix/store/a05pa9n714yf9wdwynhyl05gnl46y59d-lz4-1.8.3
```
