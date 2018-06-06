From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.2 -> 0.9.3
Date: Wed, 06 Jun 2018 20:09:01 +0000
Message-ID: <41577.c395197303@nixpkgs.nixlore.dev>
In-Reply-To: <41577@nixpkgs.nixlore.dev>
References: <41577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41577#issuecomment-395197303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41577&attempt_id=0d1c4f4d-da6f-4152-b19b-a1589d4cbd09)

Attempted: joker

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3
/nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1q303p35nm98b8v144msrvwjxhnjsqpg-joker-0.9.3...
/nix/store/gg4grkpfg0lzcsx75vdmphihxpz5zf92-joker-0.9.3-bin
```
