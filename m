From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2018-02-09T22-40-05Z -> 2018-03-19T19-22-06Z
Date: Sun, 25 Mar 2018 09:50:36 +0000
Message-ID: <37740.c375958080@nixpkgs.nixlore.dev>
In-Reply-To: <37740@nixpkgs.nixlore.dev>
References: <37740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37740#issuecomment-375958080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37740&attempt_id=9fb98d42-2a27-48d3-b03a-3caba16d59bd)

Attempted: minio

Partial log (click to expand)
```
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/cloud.google.com/go/internal/version/update_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /tmp/nix-build-minio-2018-03-19T19-22-06Z.drv-0 in /nix/store/gghzv5bk5f8h8s3qk22qmnr1a2pbh55v-minio-2018-03-19T19-22-06Z...
/nix/store/gnmjs8dy954zliwdhf8r7ikka31pisq4-minio-2018-03-19T19-22-06Z-bin
```
