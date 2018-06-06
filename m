From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.2 -> 0.9.3
Date: Wed, 06 Jun 2018 20:08:37 +0000
Message-ID: <41577.c395197178@nixpkgs.nixlore.dev>
In-Reply-To: <41577@nixpkgs.nixlore.dev>
References: <41577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41577#issuecomment-395197178
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41577&attempt_id=0ebd5dd5-5e3f-42f3-a77f-0df379ba7c5b)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3
/nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/wggcb0d44lnh5rn9g00as1lsvm2vf6j4-joker-0.9.3...
/nix/store/h8l6jx022c72qk3dfdpvznw76fqj783k-joker-0.9.3-bin
```
