From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: update to 2018-08-16
Date: Thu, 23 Aug 2018 13:44:12 +0000
Message-ID: <45499.c415418867@nixpkgs.nixlore.dev>
In-Reply-To: <45499@nixpkgs.nixlore.dev>
References: <45499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45499#issuecomment-415418867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45499&attempt_id=789a1007-5aa3-4cb3-882d-bd166895db56)

Attempted: bazel-deps

Partial log (click to expand)
```
INFO: Build completed successfully, 92 total actions
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16/bin
patching script interpreter paths in /nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16
/nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16/bin/.gen_maven_deps.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16...
/nix/store/g187k46dyb9idwflyzqgj2v06zbci7i0-bazel-deps-2018-08-16
```
