From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 09:11:08 +0000
Message-ID: <45044.c413139874@nixpkgs.nixlore.dev>
In-Reply-To: <45044@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#issuecomment-413139874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45044&attempt_id=0786feea-a20b-4a50-8e2e-1a5ad381c891)

Attempted: rivet, yoda

Partial log (click to expand)
```
    ./mk-analysis-json
/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash: ./mk-analysis-html: /usr/bin/env: bad interpreter: No such file or directory
make[1]: *** [Makefile:597: analyses.html] Error 126
make[1]: *** Waiting for unfinished jobs....
/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash: ./mk-analysis-json: /usr/bin/env: bad interpreter: No such file or directory
make[1]: *** [Makefile:602: analyses.json] Error 126
make[1]: Leaving directory '/build/Rivet-2.6.1/doc'
make: *** [Makefile:556: all-recursive] Error 1
builder for '/nix/store/wqcq20c5zb6kh45669nwmi9pvlqk4c5q-rivet-2.6.1.drv' failed with exit code 2
error: build of '/nix/store/wqcq20c5zb6kh45669nwmi9pvlqk4c5q-rivet-2.6.1.drv' failed
```
