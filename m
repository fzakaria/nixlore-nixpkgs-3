From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 1.16.1 -> 1.24.3
Date: Sun, 18 Feb 2018 13:40:48 +0000
Message-ID: <35104.c366516922@nixpkgs.nixlore.dev>
In-Reply-To: <35104@nixpkgs.nixlore.dev>
References: <35104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35104#issuecomment-366516922
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35104&attempt_id=2d676cce-ac56-4c9e-b7dd-660382a6ef4e)

Partial log (click to expand)
```
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/bin/dartdevc: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/bin/pub: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/bin/dart2js: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/bin/dartfmt: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/bin/dartanalyzer: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/lib/analysis_server/tool/spec/generate_files: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/lib/analyzer/tool/generate_files: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3/lib/front_end/tool/fasta: interpreter directive changed from "/bin/bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-dart-1.24.3.drv-0 in /nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3...
/nix/store/c6wzik353cj0n6kcccgvih7qqmvyi33q-dart-1.24.3
```
