From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.9.1 -> 0.10.0
Date: Wed, 13 Jun 2018 19:45:03 +0000
Message-ID: <41942.c397061868@nixpkgs.nixlore.dev>
In-Reply-To: <41942@nixpkgs.nixlore.dev>
References: <41942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41942#issuecomment-397061868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41942&attempt_id=bd65d98b-d315-4b8a-a8a5-776538277d3e)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/google.golang.org/grpc/channelz/regenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/benchmark.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/ulikunitz/xz/make-docs: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/ylgd09yyj6hvdzpx68rcqr3mzkq2029q-terraform-provider-ibm-0.10.0/share/go/src/github.com/terraform-providers/terraform-provider-ibm/vendor/github.com/posener/complete/test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
/nix/store/0cqsfgwi9dz4ljwfd499b2j8phwszvwm-terraform-provider-ibm-0.10.0-bin
```
