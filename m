From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.3 -> 0.9.4
Date: Wed, 11 Jul 2018 09:46:57 +0000
Message-ID: <43334.c404110812@nixpkgs.nixlore.dev>
In-Reply-To: <43334@nixpkgs.nixlore.dev>
References: <43334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43334#issuecomment-404110812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43334&attempt_id=ce0d5e8e-eba2-46e1-9fa8-6b80cef635a0)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4
/nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fy9gc3ifl8rszxrz3d1acqr6556z4v2c-joker-0.9.4...
/nix/store/bxj8rzmixagx4qxp7byrnczxlrvnha6d-joker-0.9.4-bin
```
