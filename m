From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.6.2 -> 0.7.1
Date: Wed, 28 Feb 2018 07:54:36 +0000
Message-ID: <35923.c369151357@nixpkgs.nixlore.dev>
In-Reply-To: <35923@nixpkgs.nixlore.dev>
References: <35923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35923#issuecomment-369151357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35923&attempt_id=74cd7b41-a652-4955-a4d9-9eba2825d025)

Partial log (click to expand)
```
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ugorji/go/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/sh"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
/nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1/share/go/src/github.com/hashicorp/nomad/website/scripts/deploy.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/41q7v6bhn9dx3i8v7w6vjj2bx458h3sw-nomad-0.7.1...
/nix/store/3i9pjag5ss0cywrka32n4ss38cz8f6h3-nomad-0.7.1-bin
```
