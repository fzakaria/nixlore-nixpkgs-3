From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.16.0 -> 9.1.17.0
Date: Thu, 26 Apr 2018 19:15:53 +0000
Message-ID: <39540.c384759010@nixpkgs.nixlore.dev>
In-Reply-To: <39540@nixpkgs.nixlore.dev>
References: <39540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39540#issuecomment-384759010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39540&attempt_id=a225c190-b251-4dbd-b882-86dd1ac84a2f)

Attempted: jruby

Partial log (click to expand)
```
shrinking /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/lib/jni/x86_64-OpenBSD/libjffi-1.2.so
shrinking /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/lib/jni/x86_64-FreeBSD/libjffi-1.2.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/lib  /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/bin
patching script interpreter paths in /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0
/nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0...
/nix/store/g4a83h4462412zd3cf95j5ny19bxgha6-jruby-9.1.17.0
```
