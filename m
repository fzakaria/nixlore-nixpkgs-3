From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libSM: 1.2.2 -> 1.2.3
Date: Sun, 21 Oct 2018 20:55:29 +0000
Message-ID: <48174.c431703167@nixpkgs.nixlore.dev>
In-Reply-To: <48174@nixpkgs.nixlore.dev>
References: <48174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48174#issuecomment-431703167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48174&attempt_id=51be2792-d863-4856-b71c-6fbced88696b)

Attempted: xorg.libSM

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1bd13w12i64826ql43b4r63jb76prbq0-libSM-1.2.3-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bd13w12i64826ql43b4r63jb76prbq0-libSM-1.2.3-dev/lib
patching script interpreter paths in /nix/store/1bd13w12i64826ql43b4r63jb76prbq0-libSM-1.2.3-dev
checking for references to /build in /nix/store/1bd13w12i64826ql43b4r63jb76prbq0-libSM-1.2.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/6081xxl9qgkznv6qlysy1y5k1n8fb6sk-libSM-1.2.3-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6081xxl9qgkznv6qlysy1y5k1n8fb6sk-libSM-1.2.3-doc
checking for references to /build in /nix/store/6081xxl9qgkznv6qlysy1y5k1n8fb6sk-libSM-1.2.3-doc...
/nix/store/rwh6j0qjlc5qgcmcbban2rx9bqk99b51-libSM-1.2.3
```
