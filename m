From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update minio client and server
Date: Tue, 13 Feb 2018 22:49:13 +0000
Message-ID: <34942.c365432130@nixpkgs.nixlore.dev>
In-Reply-To: <34942@nixpkgs.nixlore.dev>
References: <34942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34942#issuecomment-365432130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34942&attempt_id=913f792a-034e-4cc7-a32f-14fa39b1982e)

Partial log (click to expand)
```
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/sh"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash -e"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
/nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/yq03c2ny43mc24j7dq5riznzb09ddhpq-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/dvc5nyddfdggrkk4s8f8q475niny9xcb-minio-2018-02-09T22-40-05Z...
/nix/store/r07f4zspryy2hiaxpz24pxzcaaj7i94g-minio-2018-02-09T22-40-05Z-bin
/nix/store/cm8vdmm3zckrb6h9gqck33iqs7mfq6zz-minio-client-2018-02-09T23-07-36Z-bin
```
