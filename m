From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 14:50:15 +0000
Message-ID: <38936.c381334329@nixpkgs.nixlore.dev>
In-Reply-To: <38936@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#issuecomment-381334329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38936&attempt_id=43d4d109-1209-40c8-bbaa-263c37bddbcd)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5/bin
patching script interpreter paths in /nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5
/nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5...
/nix/store/hk8rlxk9frsl3fv9hszdw5d18hkqqgsa-testssl.sh-2.9.5-5
```
