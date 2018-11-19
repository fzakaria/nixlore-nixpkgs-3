From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.2.1.0 -> 9.2.4.0
Date: Mon, 19 Nov 2018 12:36:40 +0000
Message-ID: <50716.c439878841@nixpkgs.nixlore.dev>
In-Reply-To: <50716@nixpkgs.nixlore.dev>
References: <50716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50716#issuecomment-439878841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50716&attempt_id=d419c6a4-3a3d-40ef-b0ae-3826b5cdc4ef)

Attempted: jruby

Partial log (click to expand)
```
shrinking /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/lib/jni/x86_64-SunOS/libjffi-1.2.so
shrinking /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/lib/jni/arm-Linux/libjffi-1.2.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/lib  /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/bin
patching script interpreter paths in /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0
/nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0...
/nix/store/7vi0vxif3aqa6hjm7chyn4k0yn4dqp2q-jruby-9.2.4.0
```
