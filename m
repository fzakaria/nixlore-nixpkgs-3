From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minio server and client update
Date: Wed, 16 May 2018 22:08:01 +0000
Message-ID: <40616.c389681405@nixpkgs.nixlore.dev>
In-Reply-To: <40616@nixpkgs.nixlore.dev>
References: <40616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40616#issuecomment-389681405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40616&attempt_id=b2cefdc8-2d8c-43db-ac44-c877a05d8e0c)

Attempted: minio, minio-client

Partial log (click to expand)
```
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/27xklqlfr6gb2x5f40p5mq58g5d201lf-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/sgwlcl3dwcs1z47rlfjy41by7yww91ab-minio-2018-05-11T00-29-24Z-bin
/nix/store/ii014hfy6a35brb9g27w3ibngagxfsj5-minio-client-2018-04-28T00-08-20Z-bin
```
