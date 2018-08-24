From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijail: android-8.0.0_r34 -> android-9.0.0_r3
Date: Fri, 24 Aug 2018 16:46:07 +0000
Message-ID: <45590.c415816006@nixpkgs.nixlore.dev>
In-Reply-To: <45590@nixpkgs.nixlore.dev>
References: <45590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45590#issuecomment-415816006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45590&attempt_id=bfbb13c2-456c-4b2e-b14a-fbeb2537407b)

Attempted: minijail

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3
shrinking /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3/bin/minijail0
shrinking /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3/lib/libminijail.so
shrinking /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3/lib/libminijailpreload.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3/lib  /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3/bin
patching script interpreter paths in /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3
checking for references to /build in /nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3...
/nix/store/9bwfk3lfgcshgxq0dvs3xb6gxgs8w9pw-minijail-android-9.0.0_r3
```
