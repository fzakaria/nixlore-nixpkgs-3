From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2018-02-09T22-40-05Z -> 2018-03-19T19-22-06Z
Date: Sun, 25 Mar 2018 09:52:04 +0000
Message-ID: <37740.c375958159@nixpkgs.nixlore.dev>
In-Reply-To: <37740@nixpkgs.nixlore.dev>
References: <37740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37740#issuecomment-375958159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37740&attempt_id=2067e2be-8d0b-4514-ab2b-80c294ef362e)

Attempted: minio

Partial log (click to expand)
```
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/cloud.google.com/go/internal/version/update_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vqzhb1609d53ikkivfgbjf75mq5jvk9a-minio-2018-03-19T19-22-06Z...
/nix/store/6pxav0vllm1q8g3pv0fa4y2pl5lmlplf-minio-2018-03-19T19-22-06Z-bin
```
