From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.29.2 -> 3.30.0
Date: Mon, 19 Nov 2018 08:38:43 +0000
Message-ID: <50686.c439812069@nixpkgs.nixlore.dev>
In-Reply-To: <50686@nixpkgs.nixlore.dev>
References: <50686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50686#issuecomment-439812069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50686&attempt_id=cc058cec-e4e0-428e-a18d-249fc196f63b)

Attempted: mopidy-iris

Partial log (click to expand)
```
/build/Mopidy-Iris-3.30.0
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0/lib
patching script interpreter paths in /nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0
/nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0/lib/python2.7/site-packages/mopidy_iris/system.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0...
/nix/store/lwwcc6kwm4l7xxwx05dlx3y2z9bj6cyk-Mopidy-Iris-3.30.0
```
