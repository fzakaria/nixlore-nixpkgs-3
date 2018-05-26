From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 9.1.17.0 -> 9.2.0.0
Date: Sat, 26 May 2018 21:27:59 +0000
Message-ID: <41115.c392289170@nixpkgs.nixlore.dev>
In-Reply-To: <41115@nixpkgs.nixlore.dev>
References: <41115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41115#issuecomment-392289170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41115&attempt_id=d3513a60-5070-44f5-83fa-6977e5181a4c)

Attempted: jruby

Partial log (click to expand)
```
shrinking /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/lib/jni/x86_64-OpenBSD/libjffi-1.2.so
shrinking /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/lib/jni/x86_64-FreeBSD/libjffi-1.2.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/lib  /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/bin
patching script interpreter paths in /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0
/nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/bin/.jruby-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/bin/.jruby.bash-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0/tool/nailgun/configure: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0...
/nix/store/7z2hqh1n5lnicdqzdl7na182kbl1assi-jruby-9.2.0.0
```
