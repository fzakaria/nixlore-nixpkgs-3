From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2017-09-29T19-16-56Z -> 2018-01-02T23-07-00Z
Date: Thu, 11 Jan 2018 20:43:11 +0000
Message-ID: <33724.r88299929@nixpkgs.nixlore.dev>
In-Reply-To: <33724@nixpkgs.nixlore.dev>
References: <33724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33724#pullrequestreview-88299929
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for x86_64-darwin without sandboxing

```
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/cloud.google.com/go/internal/version/update_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/sh"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/sh"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash -e"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/rapb2hfcjxw4j6rbhhdhai9d4hf5d34s-minio-2018-01-02T23-07-00Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash"
/nix/store/b8j3c4fswn53x3n878dyhfq4swfp6skv-minio-2018-01-02T23-07-00Z-bin
```

Reviewed-by: LnL7 <LnL7@users.noreply.github.com>
