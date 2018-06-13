From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.9.1 -> 0.10.0
Date: Wed, 13 Jun 2018 19:45:46 +0000
Message-ID: <41942.c397062060@nixpkgs.nixlore.dev>
In-Reply-To: <41942@nixpkgs.nixlore.dev>
References: <41942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41942#issuecomment-397062060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41942&attempt_id=74ff13ee-4e97-4582-a0f5-b5e2772c34f1)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/benchmark.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/health/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x8i73wnccdv5ih3pnpwsvlp5dcjv378w-terraform-provider-ibm-0.10.0...
/nix/store/7fv5hr3ny064qimkbksd4zd7bbvcii75-terraform-provider-ibm-0.10.0-bin
```
