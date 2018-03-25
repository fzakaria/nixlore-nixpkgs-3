From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2018-02-09T22-40-05Z -> 2018-03-19T19-22-06Z
Date: Sun, 25 Mar 2018 09:56:12 +0000
Message-ID: <37740.c375958356@nixpkgs.nixlore.dev>
In-Reply-To: <37740@nixpkgs.nixlore.dev>
References: <37740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37740#issuecomment-375958356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37740&attempt_id=9ba43071-e4c2-4f30-9da1-405ed509c034)

Attempted: minio

Partial log (click to expand)
```
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/buildscripts/benchcmp.sh: interpreter directive changed from "/bin/bash          " to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/cloud.google.com/go/internal/version/update_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash -e"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/6qfxa1lg2w721r4g1wyj6xagzxff8kn3-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/ga36wi954ww4p0id0njpznah6l15x899-minio-2018-03-19T19-22-06Z-bin
```
