From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul-template: 0.18.1 -> 0.19.4
Date: Mon, 26 Feb 2018 02:12:21 +0000
Message-ID: <35601.c368370540@nixpkgs.nixlore.dev>
In-Reply-To: <35601@nixpkgs.nixlore.dev>
References: <35601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35601#issuecomment-368370540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35601&attempt_id=a72789df-ad17-472e-af2d-2dbf1272420b)

Partial log (click to expand)
```
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/gocql/gocql/integration.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/golang/protobuf/ptypes/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/lib/pq/.travis.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/github.com/SermoDigital/jose/_test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/mnn4s7izq05szh53bcb0pkjrpcprdscp-consul-template-0.19.4/share/go/src/github.com/hashicorp/consul-template/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/yyfh9rlymaf75dlb8yfzm5cqcv71yfzr-consul-template-0.19.4-bin
```
