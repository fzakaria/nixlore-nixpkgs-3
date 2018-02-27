From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.8.7 -> 0.8.9
Date: Tue, 27 Feb 2018 05:05:27 +0000
Message-ID: <35741.c368748740@nixpkgs.nixlore.dev>
In-Reply-To: <35741@nixpkgs.nixlore.dev>
References: <35741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35741#issuecomment-368748740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35741&attempt_id=f7a8fee4-59b3-4684-bc82-9edc88ede85b)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/h0bbwyf4zkq6paasjiin805ih0yh00ql-joker-0.8.9-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/flag-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/std/generate-std.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/build-all.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/linter-tests.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3m75bkmdff60psjfhxxg13z0qmai3sd9-joker-0.8.9/share/go/src/github.com/candid82/joker/test-linter.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/h0bbwyf4zkq6paasjiin805ih0yh00ql-joker-0.8.9-bin
```
