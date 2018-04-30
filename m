From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.40 -> 1.2.41
Date: Mon, 30 Apr 2018 22:47:45 +0000
Message-ID: <39765.c385551474@nixpkgs.nixlore.dev>
In-Reply-To: <39765@nixpkgs.nixlore.dev>
References: <39765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39765#issuecomment-385551474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39765&attempt_id=997a78ca-db32-4cd4-a117-39f6fc21c2eb)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/lib  /nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin
patching script interpreter paths in /nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41...
/nix/store/szrkiz2lnrn97rhs7fv5hnmh12paykap-kotlin-1.2.41
```
