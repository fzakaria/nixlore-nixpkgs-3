From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: 2018-08-16 -> 2018-11-01
Date: Sun, 04 Nov 2018 16:57:00 +0000
Message-ID: <49738.c435686226@nixpkgs.nixlore.dev>
In-Reply-To: <49738@nixpkgs.nixlore.dev>
References: <49738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49738#issuecomment-435686226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49738&attempt_id=f267a711-7e82-4386-97a0-273668cf8a3c)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: Build completed successfully, 97 total actions
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01/bin
patching script interpreter paths in /nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01
/nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01...
/nix/store/jdalnzxdjhrf4pv97vhqn3y0g9qh5k2i-bazel-deps-2018-11-01
```
