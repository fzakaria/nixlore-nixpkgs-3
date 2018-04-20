From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 1.2.31 -> 1.2.40
Date: Fri, 20 Apr 2018 11:47:28 +0000
Message-ID: <39227.c383071473@nixpkgs.nixlore.dev>
In-Reply-To: <39227@nixpkgs.nixlore.dev>
References: <39227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39227#issuecomment-383071473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39227&attempt_id=7f942e9d-e833-47c9-92dc-acbb11faf27f)

Attempted: kotlin

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/lib  /nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin
patching script interpreter paths in /nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin/.kotlin-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin/.kotlin-dce-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin/.kotlinc-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin/.kotlinc-js-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40/bin/.kotlinc-jvm-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40...
/nix/store/lk6arpaql83zj36lwj9nfylghi82d8lw-kotlin-1.2.40
```
