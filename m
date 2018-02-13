From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update minio client and server
Date: Tue, 13 Feb 2018 22:49:51 +0000
Message-ID: <34942.c365432282@nixpkgs.nixlore.dev>
In-Reply-To: <34942@nixpkgs.nixlore.dev>
References: <34942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34942#issuecomment-365432282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34942&attempt_id=6cd57cf1-c3ba-46c6-ba86-5534d5f07b49)

Partial log (click to expand)
```
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/cloud.google.com/go/internal/version/update_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash -e"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/gc1xxmmanyj61dh98sq7pqfqmmcsiwk0-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/sh"
/nix/store/97cjbvmdgfmci9mj7mb9zi3plfd6ac0m-minio-2018-02-09T22-40-05Z-bin
/nix/store/lk6qxz95xghb4hgnk78fz83i97z0y8ss-minio-client-2018-02-09T23-07-36Z-bin
```
