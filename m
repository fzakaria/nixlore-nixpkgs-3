From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at: run tests
Date: Fri, 16 Nov 2018 16:32:11 +0000
Message-ID: <50461.c439449356@nixpkgs.nixlore.dev>
In-Reply-To: <50461@nixpkgs.nixlore.dev>
References: <50461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50461#issuecomment-439449356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50461&attempt_id=d5d46b91-b8e3-4b2b-8eb2-c690aecabb77)

Attempted: at

Partial log (click to expand)
```
shrinking /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/sbin/atd
shrinking /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/bin/at
gzipping man pages under /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/bin  /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/sbin
patching script interpreter paths in /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23
/nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/sbin/atrun: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/bin/batch: interpreter directive changed from " /bin/sh -e" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23...
moving /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/sbin/* to /nix/store/1pz69mqa8pb2cxjzz71zwcpp4by6069i-at-3.1.23/bin
```
